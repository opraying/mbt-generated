///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion>
/// java: androidx.work.WorkQuery$Companion
pub struct WorkQuery_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Companion with fn from_jobject(
  obj,
) {
  WorkQuery_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Companion with fn static_class_name() {
  Some(b"androidx/work/WorkQuery$Companion")
}

///|
pub impl Eq for WorkQuery_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkQuery_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkQuery_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkQuery_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkQuery_Companion with Eq::{equal, not_equal}

///|
pub extend WorkQuery_Companion with Hash::{hash_combine, hash}

///|
pub extend WorkQuery_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkQuery_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkQuery_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkQuery_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkQuery_Companion {
  fn as_work_query_companion(Self) -> WorkQuery_Companion
}

///|
pub impl IsWorkQuery_Companion for WorkQuery_Companion with fn as_work_query_companion(
  self,
) {
  self
}

///|
pub extend WorkQuery_Companion with IsWorkQuery_Companion::{
  as_work_query_companion,
}

///|
pub impl @JavaLang.IsObject for WorkQuery_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkQuery_Companion with @JavaLang.IsObject::{as_object}

///|
let m_work_query_companion__from_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromIds", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/util/UUID;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Companion::from_ids(
  self : WorkQuery_Companion,
  ids : T,
) -> WorkQuery {
  let value = m_work_query_companion__from_ids.invoke_obj_obj(
    self.0,
    ids.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_ids_array_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromIds", b"([Ljava/util/UUID;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromIds(java.util.UUID[])>
pub fn WorkQuery_Companion::from_ids_array_uuid(
  self : WorkQuery_Companion,
  ids : @JniRuntime.JObjectArray[@JavaUtil.UUID],
) -> WorkQuery {
  let value = m_work_query_companion__from_ids_array_uuid.invoke_obj_obj(
    self.0,
    ids.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromStates", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// signature: (Ljava/util/List<+Landroidx/work/WorkInfo$State;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromStates(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Companion::from_states(
  self : WorkQuery_Companion,
  states : T,
) -> WorkQuery {
  let value = m_work_query_companion__from_states.invoke_obj_obj(
    self.0,
    states.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_states_array_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromStates", b"([Landroidx/work/WorkInfo$State;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromStates(androidx.work.WorkInfo.State[])>
pub fn WorkQuery_Companion::from_states_array_state(
  self : WorkQuery_Companion,
  states : @JniRuntime.JObjectArray[WorkInfo_State],
) -> WorkQuery {
  let value = m_work_query_companion__from_states_array_state.invoke_obj_obj(
    self.0,
    states.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromTags", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromTags(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Companion::from_tags(
  self : WorkQuery_Companion,
  tags : T,
) -> WorkQuery {
  let value = m_work_query_companion__from_tags.invoke_obj_obj(
    self.0,
    tags.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_tags_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromTags", b"([Ljava/lang/String;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromTags(java.lang.String[])>
pub fn WorkQuery_Companion::from_tags_array_string(
  self : WorkQuery_Companion,
  tags : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> WorkQuery {
  let value = m_work_query_companion__from_tags_array_string.invoke_obj_obj(
    self.0,
    tags.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_unique_work_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromUniqueWorkNames", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromUniqueWorkNames(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Companion::from_unique_work_names(
  self : WorkQuery_Companion,
  unique_work_names : T,
) -> WorkQuery {
  let value = m_work_query_companion__from_unique_work_names.invoke_obj_obj(
    self.0,
    unique_work_names.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_companion__from_unique_work_names_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Companion", b"fromUniqueWorkNames", b"([Ljava/lang/String;)Landroidx/work/WorkQuery;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Companion#fromUniqueWorkNames(java.lang.String[])>
pub fn WorkQuery_Companion::from_unique_work_names_array_string(
  self : WorkQuery_Companion,
  unique_work_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> WorkQuery {
  let value = m_work_query_companion__from_unique_work_names_array_string.invoke_obj_obj(
    self.0,
    unique_work_names.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkQuery_Companion::cast(
  obj : T,
) -> WorkQuery_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
