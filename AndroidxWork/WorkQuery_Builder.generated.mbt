///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder>
/// java: androidx.work.WorkQuery$Builder
pub struct WorkQuery_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Builder with fn from_jobject(obj) {
  WorkQuery_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery_Builder with fn static_class_name() {
  Some(b"androidx/work/WorkQuery$Builder")
}

///|
pub impl Eq for WorkQuery_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkQuery_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkQuery_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkQuery_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkQuery_Builder with Eq::{equal, not_equal}

///|
pub extend WorkQuery_Builder with Hash::{hash_combine, hash}

///|
pub extend WorkQuery_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkQuery_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkQuery_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkQuery_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkQuery_Builder {
  fn as_work_query_builder(Self) -> WorkQuery_Builder
}

///|
pub impl IsWorkQuery_Builder for WorkQuery_Builder with fn as_work_query_builder(
  self,
) {
  self
}

///|
pub extend WorkQuery_Builder with IsWorkQuery_Builder::{as_work_query_builder}

///|
pub impl @JavaLang.IsObject for WorkQuery_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkQuery_Builder with @JavaLang.IsObject::{as_object}

///|
let f_work_query_builder__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkQuery$Builder", b"Companion", b"Landroidx/work/WorkQuery$Builder$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#Companion>
pub fn WorkQuery_Builder::get_companion() -> WorkQuery_Builder_Companion {
  match f_work_query_builder__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkQuery_Builder_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery_Builder_Companion::from_jobject(obj)
  }
}

///|
let m_work_query_builder__add_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"addIds", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/util/UUID;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#addIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::add_ids(
  self : WorkQuery_Builder,
  ids : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__add_ids.invoke_obj_obj(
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
let m_work_query_builder__add_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"addStates", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<+Landroidx/work/WorkInfo$State;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#addStates(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::add_states(
  self : WorkQuery_Builder,
  states : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__add_states.invoke_obj_obj(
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
let m_work_query_builder__add_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"addTags", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#addTags(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::add_tags(
  self : WorkQuery_Builder,
  tags : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__add_tags.invoke_obj_obj(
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
let m_work_query_builder__add_unique_work_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"addUniqueWorkNames", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#addUniqueWorkNames(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::add_unique_work_names(
  self : WorkQuery_Builder,
  unique_work_names : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__add_unique_work_names.invoke_obj_obj(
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
let m_work_query_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"build", b"()Landroidx/work/WorkQuery;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#build()>
pub fn WorkQuery_Builder::build(self : WorkQuery_Builder) -> WorkQuery {
  let value = m_work_query_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery::from_jobject(obj)
  }
}

///|
let m_work_query_builder__from_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"fromIds", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  true,
)

///|
/// signature: (Ljava/util/List<Ljava/util/UUID;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#fromIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::from_ids(
  ids : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__from_ids.invoke_static_obj_obj(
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
let m_work_query_builder__from_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"fromStates", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  true,
)

///|
/// signature: (Ljava/util/List<+Landroidx/work/WorkInfo$State;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#fromStates(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::from_states(
  states : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__from_states.invoke_static_obj_obj(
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
let m_work_query_builder__from_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"fromTags", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  true,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#fromTags(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::from_tags(
  tags : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__from_tags.invoke_static_obj_obj(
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
let m_work_query_builder__from_unique_work_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery$Builder", b"fromUniqueWorkNames", b"(Ljava/util/List;)Landroidx/work/WorkQuery$Builder;",
  true,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery.Builder#fromUniqueWorkNames(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery_Builder::from_unique_work_names(
  unique_work_names : T,
) -> WorkQuery_Builder {
  let value = m_work_query_builder__from_unique_work_names.invoke_static_obj_obj(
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
pub fn[T : @JniRuntime.JavaObject] WorkQuery_Builder::cast(
  obj : T,
) -> WorkQuery_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
