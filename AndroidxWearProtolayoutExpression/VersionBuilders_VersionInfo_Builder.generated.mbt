///|
/// Builder for `VersionInfo`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo.Builder>
/// java: androidx.wear.protolayout.expression.VersionBuilders$VersionInfo$Builder
pub struct VersionBuilders_VersionInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VersionBuilders_VersionInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VersionBuilders_VersionInfo_Builder with fn from_jobject(
  obj,
) {
  VersionBuilders_VersionInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for VersionBuilders_VersionInfo_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder",
  )
}

///|
pub impl Eq for VersionBuilders_VersionInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VersionBuilders_VersionInfo_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VersionBuilders_VersionInfo_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VersionBuilders_VersionInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VersionBuilders_VersionInfo_Builder with Eq::{equal, not_equal}

///|
pub extend VersionBuilders_VersionInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend VersionBuilders_VersionInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for VersionBuilders_VersionInfo_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VersionBuilders_VersionInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VersionBuilders_VersionInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsVersionBuilders_VersionInfo_Builder {
  fn as_version_builders_version_info_builder(Self) -> VersionBuilders_VersionInfo_Builder
}

///|
pub impl IsVersionBuilders_VersionInfo_Builder for VersionBuilders_VersionInfo_Builder with fn as_version_builders_version_info_builder(
  self,
) {
  self
}

///|
pub extend VersionBuilders_VersionInfo_Builder with IsVersionBuilders_VersionInfo_Builder::{
  as_version_builders_version_info_builder,
}

///|
pub impl @JavaLang.IsObject for VersionBuilders_VersionInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VersionBuilders_VersionInfo_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_version_builders_version_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder", b"build",
  b"()Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo.Builder#build()>
pub fn VersionBuilders_VersionInfo_Builder::build(
  self : VersionBuilders_VersionInfo_Builder,
) -> VersionBuilders_VersionInfo {
  let value = m_version_builders_version_info_builder__build.invoke_obj_0(
    self.0,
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
let m_version_builders_version_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo.Builder#Builder()>
pub fn VersionBuilders_VersionInfo_Builder::new() -> VersionBuilders_VersionInfo_Builder {
  let made = m_version_builders_version_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => VersionBuilders_VersionInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VersionBuilders_VersionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_version_builders_version_info_builder__set_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder", b"setMajor",
  b"(I)Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder;",
  false,
)

///|
/// Sets major version. Incremented on breaking changes (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo.Builder#setMajor(int)>
pub fn VersionBuilders_VersionInfo_Builder::set_major(
  self : VersionBuilders_VersionInfo_Builder,
  major : Int32,
) -> VersionBuilders_VersionInfo_Builder {
  let value = m_version_builders_version_info_builder__set_major.invoke_obj_i32(
    self.0,
    major,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VersionBuilders_VersionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VersionBuilders_VersionInfo_Builder::from_jobject(obj)
  }
}

///|
let m_version_builders_version_info_builder__set_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder", b"setMinor",
  b"(I)Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo$Builder;",
  false,
)

///|
/// Sets minor version. Incremented on non-breaking changes (e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/VersionBuilders.VersionInfo.Builder#setMinor(int)>
pub fn VersionBuilders_VersionInfo_Builder::set_minor(
  self : VersionBuilders_VersionInfo_Builder,
  minor : Int32,
) -> VersionBuilders_VersionInfo_Builder {
  let value = m_version_builders_version_info_builder__set_minor.invoke_obj_i32(
    self.0,
    minor,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VersionBuilders_VersionInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VersionBuilders_VersionInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VersionBuilders_VersionInfo_Builder::cast(
  obj : T,
) -> VersionBuilders_VersionInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
