///|
/// Version information.
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo>
/// java: androidx.wear.protolayout.expression.VersionBuilders$VersionInfo
pub struct VersionBuilders_VersionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionBuilders_VersionInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionBuilders_VersionInfo with fn from_jobject(
  obj,
) {
  VersionBuilders_VersionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionBuilders_VersionInfo with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo")
}

///|
pub impl Eq for VersionBuilders_VersionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionBuilders_VersionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionBuilders_VersionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionBuilders_VersionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionBuilders_VersionInfo with Eq::{equal, not_equal}

///|
pub extend VersionBuilders_VersionInfo with Hash::{hash_combine, hash}

///|
pub extend VersionBuilders_VersionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionBuilders_VersionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VersionBuilders_VersionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VersionBuilders_VersionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionBuilders_VersionInfo {
  fn as_version_builders_version_info(Self) -> VersionBuilders_VersionInfo
}

///|
pub impl IsVersionBuilders_VersionInfo for VersionBuilders_VersionInfo with fn as_version_builders_version_info(
  self,
) {
  self
}

///|
pub extend VersionBuilders_VersionInfo with IsVersionBuilders_VersionInfo::{
  as_version_builders_version_info,
}

///|
pub impl @JavaLang.IsComparable for VersionBuilders_VersionInfo with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend VersionBuilders_VersionInfo with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsObject for VersionBuilders_VersionInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VersionBuilders_VersionInfo with @JavaLang.IsObject::{as_object}

///|
let m_version_builders_version_info__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"compareTo",
  b"(Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#compareTo(androidx.wear.protolayout.expression.VersionBuilders.VersionInfo)>
pub fn[T : IsVersionBuilders_VersionInfo] VersionBuilders_VersionInfo::compare_to(
  self : VersionBuilders_VersionInfo,
  other : T,
) -> Int32 {
  let value = m_version_builders_version_info__compare_to.invoke_i32_obj(
    self.0,
    other.as_version_builders_version_info().as_jobject(),
  )
  value
}

///|
let m_version_builders_version_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VersionBuilders_VersionInfo::equals(
  self : VersionBuilders_VersionInfo,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_version_builders_version_info__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_version_builders_version_info__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#getFingerprint()>
pub fn VersionBuilders_VersionInfo::fingerprint(
  self : VersionBuilders_VersionInfo,
) -> Fingerprint? {
  let value = m_version_builders_version_info__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_version_builders_version_info__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"fromProto",
  b"(Landroidx/wear/protolayout/expression/proto/VersionProto$VersionInfo;)Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#fromProto(androidx.wear.protolayout.expression.proto.VersionProto.VersionInfo)>
pub fn[T : @AndroidxWearProtolayoutExpressionProto.IsVersionProto_VersionInfo] VersionBuilders_VersionInfo::from_proto(
  proto : T,
) -> VersionBuilders_VersionInfo {
  let value = m_version_builders_version_info__from_proto.invoke_static_obj_obj(
    proto.as_version_proto_version_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VersionBuilders_VersionInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VersionBuilders_VersionInfo::from_jobject(obj)
  }
}

///|
let m_version_builders_version_info__from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"fromProto",
  b"(Landroidx/wear/protolayout/expression/proto/VersionProto$VersionInfo;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#fromProto(androidx.wear.protolayout.expression.proto.VersionProto.VersionInfo,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsVersionProto_VersionInfo,
  T1 : IsFingerprint,
] VersionBuilders_VersionInfo::from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> VersionBuilders_VersionInfo {
  let args = m_version_builders_version_info__from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_version_proto_version_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_version_builders_version_info__from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_version_builders_version_info__from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      VersionBuilders_VersionInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VersionBuilders_VersionInfo::from_jobject(obj)
  }
}

///|
let m_version_builders_version_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#hashCode()>
pub fn VersionBuilders_VersionInfo::hash_code(
  self : VersionBuilders_VersionInfo,
) -> Int32 {
  let value = m_version_builders_version_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_version_builders_version_info__major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"getMajor",
  b"()I", false,
)

///|
/// Gets major version. Incremented on breaking changes (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#getMajor()>
pub fn VersionBuilders_VersionInfo::major(
  self : VersionBuilders_VersionInfo,
) -> Int32 {
  let value = m_version_builders_version_info__major.invoke_i32_0(self.0)
  value
}

///|
let m_version_builders_version_info__minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"getMinor",
  b"()I", false,
)

///|
/// Gets minor version. Incremented on non-breaking changes (e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#getMinor()>
pub fn VersionBuilders_VersionInfo::minor(
  self : VersionBuilders_VersionInfo,
) -> Int32 {
  let value = m_version_builders_version_info__minor.invoke_i32_0(self.0)
  value
}

///|
let m_version_builders_version_info__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"toProto",
  b"()Landroidx/wear/protolayout/expression/proto/VersionProto$VersionInfo;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#toProto()>
pub fn VersionBuilders_VersionInfo::to_proto(
  self : VersionBuilders_VersionInfo,
) -> @AndroidxWearProtolayoutExpressionProto.VersionProto_VersionInfo {
  let value = m_version_builders_version_info__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.VersionProto_VersionInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.VersionProto_VersionInfo::from_jobject(
        obj,
      )
  }
}

///|
let m_version_builders_version_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo#toString()>
pub fn VersionBuilders_VersionInfo::to_string_(
  self : VersionBuilders_VersionInfo,
) -> String {
  let value = m_version_builders_version_info__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] VersionBuilders_VersionInfo::cast(
  obj : T,
) -> VersionBuilders_VersionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
