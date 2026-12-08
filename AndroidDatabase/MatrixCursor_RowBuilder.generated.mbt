///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor.RowBuilder>
/// java: android.database.MatrixCursor$RowBuilder
pub struct MatrixCursor_RowBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MatrixCursor_RowBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MatrixCursor_RowBuilder with fn from_jobject(
  obj,
) {
  MatrixCursor_RowBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MatrixCursor_RowBuilder with fn static_class_name() {
  Some(b"android/database/MatrixCursor$RowBuilder")
}

///|
pub impl Eq for MatrixCursor_RowBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MatrixCursor_RowBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MatrixCursor_RowBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MatrixCursor_RowBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MatrixCursor_RowBuilder with Eq::{equal, not_equal}

///|
pub extend MatrixCursor_RowBuilder with Hash::{hash_combine, hash}

///|
pub extend MatrixCursor_RowBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for MatrixCursor_RowBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MatrixCursor_RowBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MatrixCursor_RowBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatrixCursor_RowBuilder {
  fn as_matrix_cursor_row_builder(Self) -> MatrixCursor_RowBuilder
}

///|
pub impl IsMatrixCursor_RowBuilder for MatrixCursor_RowBuilder with fn as_matrix_cursor_row_builder(
  self,
) {
  self
}

///|
pub extend MatrixCursor_RowBuilder with IsMatrixCursor_RowBuilder::{
  as_matrix_cursor_row_builder,
}

///|
pub impl @JavaLang.IsObject for MatrixCursor_RowBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MatrixCursor_RowBuilder with @JavaLang.IsObject::{as_object}

///|
let m_matrix_cursor_row_builder__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor$RowBuilder", b"add", b"(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor.RowBuilder#add(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MatrixCursor_RowBuilder::add(
  self : MatrixCursor_RowBuilder,
  column_value : T,
) -> MatrixCursor_RowBuilder {
  let value = m_matrix_cursor_row_builder__add.invoke_obj_obj(
    self.0,
    column_value.as_object().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MatrixCursor_RowBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MatrixCursor_RowBuilder::from_jobject(obj)
  }
}

///|
let m_matrix_cursor_row_builder__add_string_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/MatrixCursor$RowBuilder", b"add", b"(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/MatrixCursor.RowBuilder#add(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MatrixCursor_RowBuilder::add_string_object(
  self : MatrixCursor_RowBuilder,
  column_name : String,
  value : T,
) -> MatrixCursor_RowBuilder {
  let args = m_matrix_cursor_row_builder__add_string_object.borrow_args(2)
  args.set_string(0, column_name)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_matrix_cursor_row_builder__add_string_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_matrix_cursor_row_builder__add_string_object.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      MatrixCursor_RowBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MatrixCursor_RowBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MatrixCursor_RowBuilder::cast(
  obj : T,
) -> MatrixCursor_RowBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
