///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder>
/// java: android.database.sqlite.SQLiteQueryBuilder
pub struct SQLiteQueryBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteQueryBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteQueryBuilder with fn from_jobject(obj) {
  SQLiteQueryBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteQueryBuilder with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteQueryBuilder")
}

///|
pub impl Eq for SQLiteQueryBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteQueryBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteQueryBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteQueryBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteQueryBuilder with Eq::{equal, not_equal}

///|
pub extend SQLiteQueryBuilder with Hash::{hash_combine, hash}

///|
pub extend SQLiteQueryBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteQueryBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteQueryBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteQueryBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteQueryBuilder {
  fn as_sq_lite_query_builder(Self) -> SQLiteQueryBuilder
}

///|
pub impl IsSQLiteQueryBuilder for SQLiteQueryBuilder with fn as_sq_lite_query_builder(
  self,
) {
  self
}

///|
pub extend SQLiteQueryBuilder with IsSQLiteQueryBuilder::{
  as_sq_lite_query_builder,
}

///|
pub impl @JavaLang.IsObject for SQLiteQueryBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteQueryBuilder with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_query_builder__append_columns : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"appendColumns", b"(Ljava/lang/StringBuilder;[Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#appendColumns(java.lang.StringBuilder,%20java.lang.String[])>
pub fn[T : @JavaLang.IsStringBuilder] SQLiteQueryBuilder::append_columns(
  s : T,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_sq_lite_query_builder__append_columns.borrow_args(2)
  let held0 = s.as_string_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = columns.as_jobject()
  args.set_obj(1, held1)
  m_sq_lite_query_builder__append_columns.invoke_static_void(args)
  m_sq_lite_query_builder__append_columns.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_sq_lite_query_builder__append_where : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"appendWhere", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#appendWhere(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SQLiteQueryBuilder::append_where(
  self : SQLiteQueryBuilder,
  in_where : T,
) -> Unit {
  m_sq_lite_query_builder__append_where.invoke_void_obj(
    self.0,
    in_where.to_char_sequence(),
  )
}

///|
let m_sq_lite_query_builder__append_where_escape_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"appendWhereEscapeString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#appendWhereEscapeString(java.lang.String)>
pub fn SQLiteQueryBuilder::append_where_escape_string(
  self : SQLiteQueryBuilder,
  in_where : String,
) -> Unit {
  let args = m_sq_lite_query_builder__append_where_escape_string.borrow_args(1)
  args.set_string(0, in_where)
  m_sq_lite_query_builder__append_where_escape_string.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__append_where_escape_string.release_args()
}

///|
let m_sq_lite_query_builder__append_where_standalone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"appendWhereStandalone", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#appendWhereStandalone(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SQLiteQueryBuilder::append_where_standalone(
  self : SQLiteQueryBuilder,
  in_where : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_sq_lite_query_builder__append_where_standalone.invoke_void_obj(
    self.0,
    in_where.to_char_sequence(),
  )
}

///|
pub fn SQLiteQueryBuilder::append_where_standalone_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sq_lite_query_builder__build_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"buildQuery", b"([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#buildQuery(java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteQueryBuilder::build_query(
  self : SQLiteQueryBuilder,
  projection_in : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_by : String,
  having : String,
  sort_order : String,
  limit : String,
) -> String? {
  let args = m_sq_lite_query_builder__build_query.borrow_args(7)
  let held0 = projection_in.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, selection)
  let held2 = selection_args.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, group_by)
  args.set_string(4, having)
  args.set_string(5, sort_order)
  args.set_string(6, limit)
  let value = m_sq_lite_query_builder__build_query.invoke_string(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__build_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_query_builder__build_query_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"buildQueryString", b"(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#buildQueryString(boolean,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteQueryBuilder::build_query_string(
  distinct : Bool,
  tables : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString],
  where_ : String,
  group_by : String,
  having : String,
  order_by : String,
  limit : String,
) -> String? {
  let args = m_sq_lite_query_builder__build_query_string.borrow_args(8)
  args.set_bool(0, distinct)
  args.set_string(1, tables)
  let held2 = columns.as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, where_)
  args.set_string(4, group_by)
  args.set_string(5, having)
  args.set_string(6, order_by)
  args.set_string(7, limit)
  let value = m_sq_lite_query_builder__build_query_string.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_sq_lite_query_builder__build_query_string.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_query_builder__build_query_string_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"buildQuery", b"([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#buildQuery(java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteQueryBuilder::build_query_string_string_string_string(
  self : SQLiteQueryBuilder,
  projection_in : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  group_by : String,
  having : String,
  sort_order : String,
  limit : String,
) -> String? {
  let args = m_sq_lite_query_builder__build_query_string_string_string_string.borrow_args(
    6,
  )
  let held0 = projection_in.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, selection)
  args.set_string(2, group_by)
  args.set_string(3, having)
  args.set_string(4, sort_order)
  args.set_string(5, limit)
  let value = m_sq_lite_query_builder__build_query_string_string_string_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_query_builder__build_query_string_string_string_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_sq_lite_query_builder__build_union_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"buildUnionQuery", b"([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#buildUnionQuery(java.lang.String[],%20java.lang.String,%20java.lang.String)>
pub fn SQLiteQueryBuilder::build_union_query(
  self : SQLiteQueryBuilder,
  sub_queries : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
  limit : String,
) -> String? {
  let args = m_sq_lite_query_builder__build_union_query.borrow_args(3)
  let held0 = sub_queries.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, sort_order)
  args.set_string(2, limit)
  let value = m_sq_lite_query_builder__build_union_query.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_query_builder__build_union_query.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_sq_lite_query_builder__build_union_sub_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"buildUnionSubQuery", b"(Ljava/lang/String;[Ljava/lang/String;Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// signature: (Ljava/lang/String;[Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#buildUnionSubQuery(java.lang.String,%20java.lang.String[],%20java.util.Set,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String)>
pub fn[T : @JavaUtil.IsSet] SQLiteQueryBuilder::build_union_sub_query(
  self : SQLiteQueryBuilder,
  type_discriminator_column : String,
  union_columns : @JniRuntime.JObjectArray[@JavaLang.JString],
  columns_present_in_table : T,
  computed_columns_offset : Int32,
  type_discriminator_value : String,
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_by : String,
  having : String,
) -> String? {
  let args = m_sq_lite_query_builder__build_union_sub_query.borrow_args(9)
  args.set_string(0, type_discriminator_column)
  let held1 = union_columns.as_jobject()
  args.set_obj(1, held1)
  let held2 = columns_present_in_table.as_set().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, computed_columns_offset)
  args.set_string(4, type_discriminator_value)
  args.set_string(5, selection)
  let held6 = selection_args.as_jobject()
  args.set_obj(6, held6)
  args.set_string(7, group_by)
  args.set_string(8, having)
  let value = m_sq_lite_query_builder__build_union_sub_query.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_query_builder__build_union_sub_query.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held6)
  value
}

///|
let m_sq_lite_query_builder__build_union_sub_query_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"buildUnionSubQuery", b"(Ljava/lang/String;[Ljava/lang/String;Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// signature: (Ljava/lang/String;[Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#buildUnionSubQuery(java.lang.String,%20java.lang.String[],%20java.util.Set,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : @JavaUtil.IsSet] SQLiteQueryBuilder::build_union_sub_query_string_string(
  self : SQLiteQueryBuilder,
  type_discriminator_column : String,
  union_columns : @JniRuntime.JObjectArray[@JavaLang.JString],
  columns_present_in_table : T,
  computed_columns_offset : Int32,
  type_discriminator_value : String,
  selection : String,
  group_by : String,
  having : String,
) -> String? {
  let args = m_sq_lite_query_builder__build_union_sub_query_string_string.borrow_args(
    8,
  )
  args.set_string(0, type_discriminator_column)
  let held1 = union_columns.as_jobject()
  args.set_obj(1, held1)
  let held2 = columns_present_in_table.as_set().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, computed_columns_offset)
  args.set_string(4, type_discriminator_value)
  args.set_string(5, selection)
  args.set_string(6, group_by)
  args.set_string(7, having)
  let value = m_sq_lite_query_builder__build_union_sub_query_string_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_query_builder__build_union_sub_query_string_string.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_query_builder__cursor_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"getCursorFactory", b"()Landroid/database/sqlite/SQLiteDatabase$CursorFactory;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#getCursorFactory()>
pub fn SQLiteQueryBuilder::cursor_factory(
  self : SQLiteQueryBuilder,
) -> SQLiteDatabase_CursorFactory? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_sq_lite_query_builder__cursor_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase_CursorFactory::from_jobject(obj))
  }
}

///|
pub fn SQLiteQueryBuilder::cursor_factory_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sq_lite_query_builder__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"delete", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#delete(android.database.sqlite.SQLiteDatabase,%20java.lang.String,%20java.lang.String[])>
pub fn[T : IsSQLiteDatabase] SQLiteQueryBuilder::delete(
  self : SQLiteQueryBuilder,
  db : T,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_sq_lite_query_builder__delete.borrow_args(3)
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, selection)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_query_builder__delete.invoke_i32(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__delete.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn SQLiteQueryBuilder::delete_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sq_lite_query_builder__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"insert", b"(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)J",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#insert(android.database.sqlite.SQLiteDatabase,%20android.content.ContentValues)>
pub fn[T0 : IsSQLiteDatabase, T1 : @AndroidContent.IsContentValues] SQLiteQueryBuilder::insert(
  self : SQLiteQueryBuilder,
  db : T0,
  values : T1,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_sq_lite_query_builder__insert.borrow_args(2)
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  let value = m_sq_lite_query_builder__insert.invoke_i64(self.0, args)
  m_sq_lite_query_builder__insert.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn SQLiteQueryBuilder::insert_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__is_distinct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"isDistinct", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#isDistinct()>
pub fn SQLiteQueryBuilder::is_distinct(
  self : SQLiteQueryBuilder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_sq_lite_query_builder__is_distinct.invoke_bool_0(self.0)
  value
}

///|
pub fn SQLiteQueryBuilder::is_distinct_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sq_lite_query_builder__is_strict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"isStrict", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#isStrict()>
pub fn SQLiteQueryBuilder::is_strict(
  self : SQLiteQueryBuilder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_sq_lite_query_builder__is_strict.invoke_bool_0(self.0)
  value
}

///|
pub fn SQLiteQueryBuilder::is_strict_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sq_lite_query_builder__is_strict_columns : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"isStrictColumns", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#isStrictColumns()>
pub fn SQLiteQueryBuilder::is_strict_columns(
  self : SQLiteQueryBuilder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sq_lite_query_builder__is_strict_columns.invoke_bool_0(self.0)
  value
}

///|
pub fn SQLiteQueryBuilder::is_strict_columns_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__is_strict_grammar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"isStrictGrammar", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#isStrictGrammar()>
pub fn SQLiteQueryBuilder::is_strict_grammar(
  self : SQLiteQueryBuilder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sq_lite_query_builder__is_strict_grammar.invoke_bool_0(self.0)
  value
}

///|
pub fn SQLiteQueryBuilder::is_strict_grammar_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#SQLiteQueryBuilder()>
pub fn SQLiteQueryBuilder::new() -> SQLiteQueryBuilder {
  let made = m_sq_lite_query_builder__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteQueryBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteQueryBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_query_builder__projection_greylist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"getProjectionGreylist", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Ljava/util/regex/Pattern;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#getProjectionGreylist()>
pub fn SQLiteQueryBuilder::projection_greylist(
  self : SQLiteQueryBuilder,
) -> @JavaUtil.Collection[@JavaUtilRegex.Pattern]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sq_lite_query_builder__projection_greylist.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Collection::from_jobject(obj))
  }
}

///|
pub fn SQLiteQueryBuilder::projection_greylist_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__projection_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"getProjectionMap", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#getProjectionMap()>
pub fn SQLiteQueryBuilder::projection_map(
  self : SQLiteQueryBuilder,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_sq_lite_query_builder__projection_map.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
pub fn SQLiteQueryBuilder::projection_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_sq_lite_query_builder__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"query", b"(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#query(android.database.sqlite.SQLiteDatabase,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsSQLiteDatabase] SQLiteQueryBuilder::query(
  self : SQLiteQueryBuilder,
  db : T,
  projection_in : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_by : String,
  having : String,
  sort_order : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_sq_lite_query_builder__query.borrow_args(7)
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection_in.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, group_by)
  args.set_string(5, having)
  args.set_string(6, sort_order)
  let value = m_sq_lite_query_builder__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_sq_lite_query_builder__query_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"query", b"(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#query(android.database.sqlite.SQLiteDatabase,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsSQLiteDatabase] SQLiteQueryBuilder::query_string(
  self : SQLiteQueryBuilder,
  db : T,
  projection_in : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_by : String,
  having : String,
  sort_order : String,
  limit : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_sq_lite_query_builder__query_string.borrow_args(8)
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection_in.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, group_by)
  args.set_string(5, having)
  args.set_string(6, sort_order)
  args.set_string(7, limit)
  let value = m_sq_lite_query_builder__query_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__query_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_sq_lite_query_builder__query_string_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"query", b"(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#query(android.database.sqlite.SQLiteDatabase,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T0 : IsSQLiteDatabase, T8 : @AndroidOs.IsCancellationSignal] SQLiteQueryBuilder::query_string_cancellation_signal(
  self : SQLiteQueryBuilder,
  db : T0,
  projection_in : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_by : String,
  having : String,
  sort_order : String,
  limit : String,
  cancellation_signal : T8,
) -> @AndroidDatabase.Cursor? {
  let args = m_sq_lite_query_builder__query_string_cancellation_signal.borrow_args(
    9,
  )
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection_in.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, group_by)
  args.set_string(5, having)
  args.set_string(6, sort_order)
  args.set_string(7, limit)
  let held8 = cancellation_signal.as_cancellation_signal().as_jobject()
  args.set_obj(8, held8)
  let value = m_sq_lite_query_builder__query_string_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_query_builder__query_string_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held8)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_sq_lite_query_builder__set_cursor_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setCursorFactory", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setCursorFactory(android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteQueryBuilder::set_cursor_factory(
  self : SQLiteQueryBuilder,
  factory : T?,
) -> Unit {
  let held0 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  m_sq_lite_query_builder__set_cursor_factory.invoke_void_obj(self.0, held0)
}

///|
let m_sq_lite_query_builder__set_distinct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setDistinct", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setDistinct(boolean)>
pub fn SQLiteQueryBuilder::set_distinct(
  self : SQLiteQueryBuilder,
  distinct : Bool,
) -> Unit {
  m_sq_lite_query_builder__set_distinct.invoke_void_bool(self.0, distinct)
}

///|
let m_sq_lite_query_builder__set_projection_greylist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setProjectionGreylist", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Ljava/util/regex/Pattern;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setProjectionGreylist(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] SQLiteQueryBuilder::set_projection_greylist(
  self : SQLiteQueryBuilder,
  projection_greylist : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match projection_greylist {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_collection().as_jobject()
  }
  m_sq_lite_query_builder__set_projection_greylist.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn SQLiteQueryBuilder::set_projection_greylist_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__set_projection_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setProjectionMap", b"(Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setProjectionMap(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] SQLiteQueryBuilder::set_projection_map(
  self : SQLiteQueryBuilder,
  column_map : T?,
) -> Unit {
  let held0 = match column_map {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_map().as_jobject()
  }
  m_sq_lite_query_builder__set_projection_map.invoke_void_obj(self.0, held0)
}

///|
let m_sq_lite_query_builder__set_strict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setStrict", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setStrict(boolean)>
pub fn SQLiteQueryBuilder::set_strict(
  self : SQLiteQueryBuilder,
  strict : Bool,
) -> Unit {
  m_sq_lite_query_builder__set_strict.invoke_void_bool(self.0, strict)
}

///|
let m_sq_lite_query_builder__set_strict_columns : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setStrictColumns", b"(Z)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setStrictColumns(boolean)>
pub fn SQLiteQueryBuilder::set_strict_columns(
  self : SQLiteQueryBuilder,
  strict_columns : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_sq_lite_query_builder__set_strict_columns.invoke_void_bool(
    self.0,
    strict_columns,
  )
}

///|
pub fn SQLiteQueryBuilder::set_strict_columns_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__set_strict_grammar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setStrictGrammar", b"(Z)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setStrictGrammar(boolean)>
pub fn SQLiteQueryBuilder::set_strict_grammar(
  self : SQLiteQueryBuilder,
  strict_grammar : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_sq_lite_query_builder__set_strict_grammar.invoke_void_bool(
    self.0,
    strict_grammar,
  )
}

///|
pub fn SQLiteQueryBuilder::set_strict_grammar_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_query_builder__set_tables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"setTables", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#setTables(java.lang.String)>
pub fn SQLiteQueryBuilder::set_tables(
  self : SQLiteQueryBuilder,
  in_tables : String?,
) -> Unit {
  let args = m_sq_lite_query_builder__set_tables.borrow_args(1)
  args.set_string_opt(0, in_tables)
  m_sq_lite_query_builder__set_tables.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__set_tables.release_args()
}

///|
let m_sq_lite_query_builder__tables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"getTables", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#getTables()>
pub fn SQLiteQueryBuilder::tables(self : SQLiteQueryBuilder) -> String? {
  let value = m_sq_lite_query_builder__tables.invoke_string_0(self.0)
  value
}

///|
let m_sq_lite_query_builder__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQueryBuilder", b"update", b"(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQueryBuilder#update(android.database.sqlite.SQLiteDatabase,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T0 : IsSQLiteDatabase, T1 : @AndroidContent.IsContentValues] SQLiteQueryBuilder::update(
  self : SQLiteQueryBuilder,
  db : T0,
  values : T1,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_sq_lite_query_builder__update.borrow_args(4)
  let held0 = db.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_sq_lite_query_builder__update.invoke_i32(self.0, args)
  args.drop_locals()
  m_sq_lite_query_builder__update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn SQLiteQueryBuilder::update_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteQueryBuilder::cast(
  obj : T,
) -> SQLiteQueryBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
