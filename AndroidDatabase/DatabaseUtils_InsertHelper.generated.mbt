///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper>
/// java: android.database.DatabaseUtils$InsertHelper
pub struct DatabaseUtils_InsertHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatabaseUtils_InsertHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatabaseUtils_InsertHelper with fn from_jobject(
  obj,
) {
  DatabaseUtils_InsertHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatabaseUtils_InsertHelper with fn static_class_name() {
  Some(b"android/database/DatabaseUtils$InsertHelper")
}

///|
pub impl Eq for DatabaseUtils_InsertHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatabaseUtils_InsertHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatabaseUtils_InsertHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatabaseUtils_InsertHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatabaseUtils_InsertHelper with Eq::{equal, not_equal}

///|
pub extend DatabaseUtils_InsertHelper with Hash::{hash_combine, hash}

///|
pub extend DatabaseUtils_InsertHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for DatabaseUtils_InsertHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatabaseUtils_InsertHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatabaseUtils_InsertHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatabaseUtils_InsertHelper {
  fn as_database_utils_insert_helper(Self) -> DatabaseUtils_InsertHelper
}

///|
pub impl IsDatabaseUtils_InsertHelper for DatabaseUtils_InsertHelper with fn as_database_utils_insert_helper(
  self,
) {
  self
}

///|
pub extend DatabaseUtils_InsertHelper with IsDatabaseUtils_InsertHelper::{
  as_database_utils_insert_helper,
}

///|
pub impl @JavaLang.IsObject for DatabaseUtils_InsertHelper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatabaseUtils_InsertHelper with @JavaLang.IsObject::{as_object}

///|
let m_database_utils_insert_helper__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20java.lang.String)>
pub fn DatabaseUtils_InsertHelper::bind(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : String,
) -> Unit {
  let args = m_database_utils_insert_helper__bind.borrow_args(2)
  args.set_i32(0, index)
  args.set_string(1, value)
  m_database_utils_insert_helper__bind.invoke_void(self.0, args)
  args.drop_locals()
  m_database_utils_insert_helper__bind.release_args()
}

///|
let m_database_utils_insert_helper__bind_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20byte[])>
pub fn DatabaseUtils_InsertHelper::bind_array_byte(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit {
  m_database_utils_insert_helper__bind_array_byte.invoke_void_i32_obj(
    self.0,
    index,
    value.as_jobject(),
  )
}

///|
let m_database_utils_insert_helper__bind_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(IZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20boolean)>
pub fn DatabaseUtils_InsertHelper::bind_bool(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : Bool,
) -> Unit {
  let args = m_database_utils_insert_helper__bind_bool.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, value)
  m_database_utils_insert_helper__bind_bool.invoke_void(self.0, args)
  m_database_utils_insert_helper__bind_bool.release_args()
}

///|
let m_database_utils_insert_helper__bind_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(ID)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20double)>
pub fn DatabaseUtils_InsertHelper::bind_double(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : Double,
) -> Unit {
  let args = m_database_utils_insert_helper__bind_double.borrow_args(2)
  args.set_i32(0, index)
  args.set_f64(1, value)
  m_database_utils_insert_helper__bind_double.invoke_void(self.0, args)
  m_database_utils_insert_helper__bind_double.release_args()
}

///|
let m_database_utils_insert_helper__bind_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(IF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20float)>
pub fn DatabaseUtils_InsertHelper::bind_float(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : Float,
) -> Unit {
  m_database_utils_insert_helper__bind_float.invoke_void_i32_f32(
    self.0,
    index,
    value,
  )
}

///|
let m_database_utils_insert_helper__bind_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20int)>
pub fn DatabaseUtils_InsertHelper::bind_int(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : Int32,
) -> Unit {
  m_database_utils_insert_helper__bind_int.invoke_void_i32_i32(
    self.0,
    index,
    value,
  )
}

///|
let m_database_utils_insert_helper__bind_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bind", b"(IJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bind(int,%20long)>
pub fn DatabaseUtils_InsertHelper::bind_long(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
  value : Int64,
) -> Unit {
  let args = m_database_utils_insert_helper__bind_long.borrow_args(2)
  args.set_i32(0, index)
  args.set_i64(1, value)
  m_database_utils_insert_helper__bind_long.invoke_void(self.0, args)
  m_database_utils_insert_helper__bind_long.release_args()
}

///|
let m_database_utils_insert_helper__bind_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"bindNull", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#bindNull(int)>
pub fn DatabaseUtils_InsertHelper::bind_null(
  self : DatabaseUtils_InsertHelper,
  index : Int32,
) -> Unit {
  m_database_utils_insert_helper__bind_null.invoke_void_i32(self.0, index)
}

///|
let m_database_utils_insert_helper__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#close()>
pub fn DatabaseUtils_InsertHelper::close(
  self : DatabaseUtils_InsertHelper,
) -> Unit {
  m_database_utils_insert_helper__close.invoke_void_0(self.0)
}

///|
let m_database_utils_insert_helper__execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"execute", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#execute()>
pub fn DatabaseUtils_InsertHelper::execute(
  self : DatabaseUtils_InsertHelper,
) -> Int64 {
  let value = m_database_utils_insert_helper__execute.invoke_i64_0(self.0)
  value
}

///|
let m_database_utils_insert_helper__get_column_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"getColumnIndex", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#getColumnIndex(java.lang.String)>
pub fn DatabaseUtils_InsertHelper::get_column_index(
  self : DatabaseUtils_InsertHelper,
  key : String,
) -> Int32 {
  let args = m_database_utils_insert_helper__get_column_index.borrow_args(1)
  args.set_string(0, key)
  let value = m_database_utils_insert_helper__get_column_index.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_database_utils_insert_helper__get_column_index.release_args()
  value
}

///|
let m_database_utils_insert_helper__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"insert", b"(Landroid/content/ContentValues;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#insert(android.content.ContentValues)>
pub fn[T : @AndroidContent.IsContentValues] DatabaseUtils_InsertHelper::insert(
  self : DatabaseUtils_InsertHelper,
  values : T,
) -> Int64 {
  let value = m_database_utils_insert_helper__insert.invoke_i64_obj(
    self.0,
    values.as_content_values().as_jobject(),
  )
  value
}

///|
let m_database_utils_insert_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"<init>", b"(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#InsertHelper(android.database.sqlite.SQLiteDatabase,%20java.lang.String)>
pub fn DatabaseUtils_InsertHelper::new(
  db : @JniRuntime.JObject,
  table_name : String,
) -> DatabaseUtils_InsertHelper {
  let args = m_database_utils_insert_helper__new.borrow_args(2)
  let held0 = db.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, table_name)
  let made = m_database_utils_insert_helper__new.invoke_new(args)
  args.drop_locals()
  m_database_utils_insert_helper__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DatabaseUtils_InsertHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatabaseUtils_InsertHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_database_utils_insert_helper__prepare_for_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"prepareForInsert", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#prepareForInsert()>
pub fn DatabaseUtils_InsertHelper::prepare_for_insert(
  self : DatabaseUtils_InsertHelper,
) -> Unit {
  m_database_utils_insert_helper__prepare_for_insert.invoke_void_0(self.0)
}

///|
let m_database_utils_insert_helper__prepare_for_replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"prepareForReplace", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#prepareForReplace()>
pub fn DatabaseUtils_InsertHelper::prepare_for_replace(
  self : DatabaseUtils_InsertHelper,
) -> Unit {
  m_database_utils_insert_helper__prepare_for_replace.invoke_void_0(self.0)
}

///|
let m_database_utils_insert_helper__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseUtils$InsertHelper", b"replace", b"(Landroid/content/ContentValues;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseUtils.InsertHelper#replace(android.content.ContentValues)>
pub fn[T : @AndroidContent.IsContentValues] DatabaseUtils_InsertHelper::replace(
  self : DatabaseUtils_InsertHelper,
  values : T,
) -> Int64 {
  let value = m_database_utils_insert_helper__replace.invoke_i64_obj(
    self.0,
    values.as_content_values().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DatabaseUtils_InsertHelper::cast(
  obj : T,
) -> DatabaseUtils_InsertHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
