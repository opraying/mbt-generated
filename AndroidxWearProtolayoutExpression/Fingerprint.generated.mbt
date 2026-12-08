///|
/// Represents a virtually unique fingerprint for a proto message.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint>
/// java: androidx.wear.protolayout.expression.Fingerprint
pub struct Fingerprint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Fingerprint with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Fingerprint with fn from_jobject(obj) {
  Fingerprint(obj)
}

///|
pub impl @JniRuntime.JavaObject for Fingerprint with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/Fingerprint")
}

///|
pub impl Eq for Fingerprint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Fingerprint with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Fingerprint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Fingerprint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Fingerprint with Eq::{equal, not_equal}

///|
pub extend Fingerprint with Hash::{hash_combine, hash}

///|
pub extend Fingerprint with Show::{output, to_string}

///|
pub impl @debug.Debug for Fingerprint with fn to_repr(self) {
  @debug.Repr::opaque_("Fingerprint", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Fingerprint with @debug.Debug::{to_repr}

///|
pub(open) trait IsFingerprint {
  fn as_fingerprint(Self) -> Fingerprint
}

///|
pub impl IsFingerprint for Fingerprint with fn as_fingerprint(self) {
  self
}

///|
pub extend Fingerprint with IsFingerprint::{as_fingerprint}

///|
pub impl @JavaLang.IsObject for Fingerprint with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Fingerprint with @JavaLang.IsObject::{as_object}

///|
let m_fingerprint__add_child_node : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"addChildNode", b"(Landroidx/wear/protolayout/expression/Fingerprint;)V",
  false,
)

///|
/// Add a child node to this fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#addChildNode(androidx.wear.protolayout.expression.Fingerprint)>
pub fn[T : IsFingerprint] Fingerprint::add_child_node(
  self : Fingerprint,
  child_node : T,
) -> Unit {
  m_fingerprint__add_child_node.invoke_void_obj(
    self.0,
    child_node.as_fingerprint().as_jobject(),
  )
}

///|
let m_fingerprint__aggregate_value_as_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"aggregateValueAsInt", b"()I",
  false,
)

///|
/// Get the aggregate numeric fingerprint, representing the message itself as well as all its child nodes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#aggregateValueAsInt()>
pub fn Fingerprint::aggregate_value_as_int(self : Fingerprint) -> Int32 {
  let value = m_fingerprint__aggregate_value_as_int.invoke_i32_0(self.0)
  value
}

///|
let m_fingerprint__child_nodes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"childNodes", b"()Ljava/util/List;",
  false,
)

///|
/// Get the child nodes.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/expression/Fingerprint;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#childNodes()>
pub fn Fingerprint::child_nodes(
  self : Fingerprint,
) -> @JavaUtil.List[Fingerprint] {
  let value = m_fingerprint__child_nodes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_fingerprint__child_nodes_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"childNodesValue", b"()I",
  false,
)

///|
/// Get the numeric fingerprint for the child nodes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#childNodesValue()>
pub fn Fingerprint::child_nodes_value(self : Fingerprint) -> Int32 {
  let value = m_fingerprint__child_nodes_value.invoke_i32_0(self.0)
  value
}

///|
let m_fingerprint__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"<init>", b"(Landroidx/wear/protolayout/proto/FingerprintProto$NodeFingerprint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#Fingerprint(androidx.wear.protolayout.proto.FingerprintProto.NodeFingerprint)>
pub fn[T : @AndroidxWearProtolayoutProto.IsFingerprintProto_NodeFingerprint] Fingerprint::new(
  proto : T,
) -> Fingerprint {
  let made = m_fingerprint__new.invoke_new_obj(
    proto.as_fingerprint_proto_node_fingerprint().as_jobject(),
  )
  match made {
    Some(obj) => Fingerprint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Fingerprint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fingerprint__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#Fingerprint(int)>
pub fn Fingerprint::new_int(self_type_value : Int32) -> Fingerprint {
  let made = m_fingerprint__new_int.invoke_new_i32(self_type_value)
  match made {
    Some(obj) => Fingerprint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Fingerprint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_fingerprint__record_property_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"recordPropertyUpdate", b"(II)V",
  false,
)

///|
/// Record a property value being updated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#recordPropertyUpdate(int,%20int)>
pub fn Fingerprint::record_property_update(
  self : Fingerprint,
  field_number : Int32,
  value_hash : Int32,
) -> Unit {
  m_fingerprint__record_property_update.invoke_void_i32_i32(
    self.0,
    field_number,
    value_hash,
  )
}

///|
let m_fingerprint__self_props_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"selfPropsValue", b"()I",
  false,
)

///|
/// Get the numeric fingerprint for the message's properties only, excluding its type and child nodes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#selfPropsValue()>
pub fn Fingerprint::self_props_value(self : Fingerprint) -> Int32 {
  let value = m_fingerprint__self_props_value.invoke_i32_0(self.0)
  value
}

///|
let m_fingerprint__self_type_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/Fingerprint", b"selfTypeValue", b"()I",
  false,
)

///|
/// Get the numeric fingerprint for the message's type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/Fingerprint#selfTypeValue()>
pub fn Fingerprint::self_type_value(self : Fingerprint) -> Int32 {
  let value = m_fingerprint__self_type_value.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Fingerprint::cast(obj : T) -> Fingerprint? {
  @JniRuntime.cast(obj.as_jobject())
}
