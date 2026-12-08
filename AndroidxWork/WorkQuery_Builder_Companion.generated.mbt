///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder.Companion>
/// java: androidx.work.WorkQuery$Builder$Companion
pub struct WorkQuery_Builder_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Builder_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Builder_Companion with fn from_jobject(
  obj,
) {
  WorkQuery_Builder_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Builder_Companion with fn static_class_name() {
  Some(b"androidx/work/WorkQuery$Builder$Companion")
}

///|
pub impl Eq for WorkQuery_Builder_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkQuery_Builder_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkQuery_Builder_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkQuery_Builder_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkQuery_Builder_Companion with Eq::{equal, not_equal}

///|
pub extend WorkQuery_Builder_Companion with Hash::{hash_combine, hash}

///|
pub extend WorkQuery_Builder_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkQuery_Builder_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkQuery_Builder_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkQuery_Builder_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkQuery_Builder_Companion {
  fn as_work_query_builder_companion(Self) -> WorkQuery_Builder_Companion
}

///|
pub impl IsWorkQuery_Builder_Companion for WorkQuery_Builder_Companion with fn as_work_query_builder_companion(
  self,
) {
  self
}

///|
pub extend WorkQuery_Builder_Companion with IsWorkQuery_Builder_Companion::{
  as_work_query_builder_companion,
}

///|
pub impl @JavaLang.IsObject for WorkQuery_Builder_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkQuery_Builder_Companion with @JavaLang.IsObject::{as_object}

///|
let m_work_query_builder_companion__from_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder$Companion", b"fromIds", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/util/UUID;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder.Companion#fromIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder_Companion::from_ids(
  self : WorkQuery_Builder_Companion,
  ids : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder_companion__from_ids.invoke_obj_obj(
    self.0,
    ids.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery_Builder::from_jobject(obj)
  }
}

///|
let m_work_query_builder_companion__from_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder$Companion", b"fromStates", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<+Landroidx/work/WorkInfo$State;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder.Companion#fromStates(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder_Companion::from_states(
  self : WorkQuery_Builder_Companion,
  states : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder_companion__from_states.invoke_obj_obj(
    self.0,
    states.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery_Builder::from_jobject(obj)
  }
}

///|
let m_work_query_builder_companion__from_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder$Companion", b"fromTags", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder.Companion#fromTags(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder_Companion::from_tags(
  self : WorkQuery_Builder_Companion,
  tags : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder_companion__from_tags.invoke_obj_obj(
    self.0,
    tags.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery_Builder::from_jobject(obj)
  }
}

///|
let m_work_query_builder_companion__from_unique_work_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder$Companion", b"fromUniqueWorkNames", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder.Companion#fromUniqueWorkNames(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder_Companion::from_unique_work_names(
  self : WorkQuery_Builder_Companion,
  unique_work_names : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder_companion__from_unique_work_names.invoke_obj_obj(
    self.0,
    unique_work_names.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkQuery_Builder_Companion::cast(
  obj : T,
) -> WorkQuery_Builder_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
