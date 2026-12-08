///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery>
/// java: androidx.work.WorkQuery
pub struct WorkQuery(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkQuery with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery with fn from_jobject(obj) {
  WorkQuery(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkQuery with fn static_class_name() {
  Some(b"androidx/work/WorkQuery")
}

///|
pub impl Eq for WorkQuery with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkQuery with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkQuery with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkQuery with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkQuery with Eq::{equal, not_equal}

///|
pub extend WorkQuery with Hash::{hash_combine, hash}

///|
pub extend WorkQuery with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkQuery with fn to_repr(self) {
  @debug.Repr::opaque_("WorkQuery", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkQuery with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkQuery {
  fn as_work_query(Self) -> WorkQuery
}

///|
pub impl IsWorkQuery for WorkQuery with fn as_work_query(self) {
  self
}

///|
pub extend WorkQuery with IsWorkQuery::{as_work_query}

///|
pub impl @JavaLang.IsObject for WorkQuery with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkQuery with @JavaLang.IsObject::{as_object}

///|
let f_work_query__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkQuery", b"Companion", b"Landroidx/work/WorkQuery$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#Companion>
pub fn WorkQuery::get_companion() -> WorkQuery_Companion {
  match f_work_query__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkQuery_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkQuery_Companion::from_jobject(obj)
  }
}

///|
let m_work_query__from_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromIds", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// signature: (Ljava/util/List<Ljava/util/UUID;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromIds(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery::from_ids(ids : T) -> WorkQuery {
  let value = m_work_query__from_ids.invoke_static_obj_obj(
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
let m_work_query__from_ids_array_uuid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromIds", b"([Ljava/util/UUID;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromIds(java.util.UUID[])>
pub fn WorkQuery::from_ids_array_uuid(
  ids : @JniRuntime.JObjectArray[@JavaUtil.UUID],
) -> WorkQuery {
  let value = m_work_query__from_ids_array_uuid.invoke_static_obj_obj(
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
let m_work_query__from_states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromStates", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// signature: (Ljava/util/List<+Landroidx/work/WorkInfo$State;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromStates(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery::from_states(states : T) -> WorkQuery {
  let value = m_work_query__from_states.invoke_static_obj_obj(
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
let m_work_query__from_states_array_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromStates", b"([Landroidx/work/WorkInfo$State;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromStates(androidx.work.WorkInfo.State[])>
pub fn WorkQuery::from_states_array_state(
  states : @JniRuntime.JObjectArray[WorkInfo_State],
) -> WorkQuery {
  let value = m_work_query__from_states_array_state.invoke_static_obj_obj(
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
let m_work_query__from_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromTags", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromTags(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery::from_tags(tags : T) -> WorkQuery {
  let value = m_work_query__from_tags.invoke_static_obj_obj(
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
let m_work_query__from_tags_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromTags", b"([Ljava/lang/String;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromTags(java.lang.String[])>
pub fn WorkQuery::from_tags_array_string(
  tags : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> WorkQuery {
  let value = m_work_query__from_tags_array_string.invoke_static_obj_obj(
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
let m_work_query__from_unique_work_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromUniqueWorkNames", b"(Ljava/util/List;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/work/WorkQuery;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromUniqueWorkNames(java.util.List)>
pub fn[T : @JavaUtil.IsList] WorkQuery::from_unique_work_names(
  unique_work_names : T,
) -> WorkQuery {
  let value = m_work_query__from_unique_work_names.invoke_static_obj_obj(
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
let m_work_query__from_unique_work_names_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"fromUniqueWorkNames", b"([Ljava/lang/String;)Landroidx/work/WorkQuery;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#fromUniqueWorkNames(java.lang.String[])>
pub fn WorkQuery::from_unique_work_names_array_string(
  unique_work_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> WorkQuery {
  let value = m_work_query__from_unique_work_names_array_string.invoke_static_obj_obj(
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
let m_work_query__ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"getIds", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/util/UUID;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#getIds()>
pub fn WorkQuery::ids(self : WorkQuery) -> @JavaUtil.List[@JavaUtil.UUID] {
  let value = m_work_query__ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_work_query__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#WorkQuery()>
pub fn WorkQuery::new() -> WorkQuery {
  let made = m_work_query__new.invoke_new_0()
  match made {
    Some(obj) => WorkQuery::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_query__new_list_list_list_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"<init>", b"(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/util/UUID;>;Ljava/util/List<Ljava/lang/String;>;Ljava/util/List<Ljava/lang/String;>;Ljava/util/List<+Landroidx/work/WorkInfo$State;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#WorkQuery(java.util.List,%20java.util.List,%20java.util.List,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : @JavaUtil.IsList,
  T2 : @JavaUtil.IsList,
  T3 : @JavaUtil.IsList,
] WorkQuery::new_list_list_list_list(
  ids : T0,
  unique_work_names : T1,
  tags : T2,
  states : T3,
) -> WorkQuery {
  let args = m_work_query__new_list_list_list_list.borrow_args(4)
  let held0 = ids.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = unique_work_names.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = states.as_list().as_jobject()
  args.set_obj(3, held3)
  let made = m_work_query__new_list_list_list_list.invoke_new(args)
  m_work_query__new_list_list_list_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => WorkQuery::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkQuery::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_query__states : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"getStates", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/work/WorkInfo$State;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#getStates()>
pub fn WorkQuery::states(self : WorkQuery) -> @JavaUtil.List[WorkInfo_State] {
  let value = m_work_query__states.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_work_query__tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"getTags", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#getTags()>
pub fn WorkQuery::tags(self : WorkQuery) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_work_query__tags.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_work_query__unique_work_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkQuery", b"getUniqueWorkNames", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkQuery#getUniqueWorkNames()>
pub fn WorkQuery::unique_work_names(
  self : WorkQuery,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_work_query__unique_work_names.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkQuery::cast(obj : T) -> WorkQuery? {
  @JniRuntime.cast(obj.as_jobject())
}
