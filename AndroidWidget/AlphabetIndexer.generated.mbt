///|
/// A helper class for adapters that implement the SectionIndexer interface.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer>
/// java: android.widget.AlphabetIndexer
pub struct AlphabetIndexer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlphabetIndexer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlphabetIndexer with fn from_jobject(obj) {
  AlphabetIndexer(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlphabetIndexer with fn static_class_name() {
  Some(b"android/widget/AlphabetIndexer")
}

///|
pub impl Eq for AlphabetIndexer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlphabetIndexer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlphabetIndexer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphabetIndexer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphabetIndexer with Eq::{equal, not_equal}

///|
pub extend AlphabetIndexer with Hash::{hash_combine, hash}

///|
pub extend AlphabetIndexer with Show::{output, to_string}

///|
pub impl @debug.Debug for AlphabetIndexer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlphabetIndexer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphabetIndexer with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphabetIndexer {
  fn as_alphabet_indexer(Self) -> AlphabetIndexer
}

///|
pub impl IsAlphabetIndexer for AlphabetIndexer with fn as_alphabet_indexer(self) {
  self
}

///|
pub extend AlphabetIndexer with IsAlphabetIndexer::{as_alphabet_indexer}

///|
pub impl @AndroidDatabase.IsDataSetObserver for AlphabetIndexer with fn as_data_set_observer(
  self,
) {
  @AndroidDatabase.DataSetObserver::from_jobject(self.0)
}

///|
pub extend AlphabetIndexer with @AndroidDatabase.IsDataSetObserver::{
  as_data_set_observer,
}

///|
pub impl IsSectionIndexer for AlphabetIndexer with fn as_section_indexer(self) {
  SectionIndexer::from_jobject(self.0)
}

///|
pub extend AlphabetIndexer with IsSectionIndexer::{as_section_indexer}

///|
pub impl @JavaLang.IsObject for AlphabetIndexer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphabetIndexer with @JavaLang.IsObject::{as_object}

///|
let f_alphabet_indexer__m_alphabet : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AlphabetIndexer", b"mAlphabet", b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#mAlphabet>
pub fn AlphabetIndexer::get_m_alphabet(
  self : AlphabetIndexer,
) -> @JavaLang.CharSequence? {
  match f_alphabet_indexer__m_alphabet.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AlphabetIndexer::set_m_alphabet(
  self : AlphabetIndexer,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alphabet_indexer__m_alphabet.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_alphabet_indexer__m_column_index : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AlphabetIndexer", b"mColumnIndex", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#mColumnIndex>
pub fn AlphabetIndexer::get_m_column_index(self : AlphabetIndexer) -> Int32 {
  f_alphabet_indexer__m_column_index.get_i32(self.0)
}

///|
pub fn AlphabetIndexer::set_m_column_index(
  self : AlphabetIndexer,
  value : Int32,
) -> Unit {
  f_alphabet_indexer__m_column_index.set_i32(self.0, value)
}

///|
let f_alphabet_indexer__m_data_cursor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AlphabetIndexer", b"mDataCursor", b"Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#mDataCursor>
pub fn AlphabetIndexer::get_m_data_cursor(
  self : AlphabetIndexer,
) -> @AndroidDatabase.Cursor? {
  match f_alphabet_indexer__m_data_cursor.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn AlphabetIndexer::set_m_data_cursor(
  self : AlphabetIndexer,
  value : @AndroidDatabase.Cursor,
) -> Unit {
  f_alphabet_indexer__m_data_cursor.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_alphabet_indexer__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"compare", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Default implementation compares the first character of word with letter.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#compare(java.lang.String,%20java.lang.String)>
pub fn AlphabetIndexer::compare(
  self : AlphabetIndexer,
  word : String,
  letter : String,
) -> Int32 {
  let args = m_alphabet_indexer__compare.borrow_args(2)
  args.set_string(0, word)
  args.set_string(1, letter)
  let value = m_alphabet_indexer__compare.invoke_i32(self.0, args)
  args.drop_locals()
  m_alphabet_indexer__compare.release_args()
  value
}

///|
let m_alphabet_indexer__get_position_for_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"getPositionForSection", b"(I)I", false,
)

///|
/// Performs a binary search or cache lookup to find the first row that matches a given section's starting letter.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#getPositionForSection(int)>
pub fn AlphabetIndexer::get_position_for_section(
  self : AlphabetIndexer,
  section_index : Int32,
) -> Int32 {
  let value = m_alphabet_indexer__get_position_for_section.invoke_i32_i32(
    self.0,
    section_index,
  )
  value
}

///|
let m_alphabet_indexer__get_section_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"getSectionForPosition", b"(I)I", false,
)

///|
/// Returns the section index for a given position in the list by querying the item and comparing it with all items in the section array.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#getSectionForPosition(int)>
pub fn AlphabetIndexer::get_section_for_position(
  self : AlphabetIndexer,
  position : Int32,
) -> Int32 {
  let value = m_alphabet_indexer__get_section_for_position.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_alphabet_indexer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"<init>", b"(Landroid/database/Cursor;ILjava/lang/CharSequence;)V",
  false,
)

///|
/// Constructs the indexer.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#AlphabetIndexer(android.database.Cursor,%20int,%20java.lang.CharSequence)>
pub fn[T0 : @AndroidDatabase.IsCursor, T2 : @JavaLang.ToCharSequence] AlphabetIndexer::new(
  cursor : T0,
  sorted_column_index : Int32,
  alphabet : T2,
) -> AlphabetIndexer {
  let args = m_alphabet_indexer__new.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, sorted_column_index)
  let held2 = alphabet.to_char_sequence()
  args.set_obj(2, held2)
  let made = m_alphabet_indexer__new.invoke_new(args)
  m_alphabet_indexer__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => AlphabetIndexer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlphabetIndexer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alphabet_indexer__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"onChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#onChanged()>
pub fn AlphabetIndexer::on_changed(self : AlphabetIndexer) -> Unit {
  m_alphabet_indexer__on_changed.invoke_void_0(self.0)
}

///|
let m_alphabet_indexer__on_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"onInvalidated", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#onInvalidated()>
pub fn AlphabetIndexer::on_invalidated(self : AlphabetIndexer) -> Unit {
  m_alphabet_indexer__on_invalidated.invoke_void_0(self.0)
}

///|
let m_alphabet_indexer__sections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"getSections", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns the section array constructed from the alphabet provided in the constructor.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#getSections()>
pub fn AlphabetIndexer::sections(
  self : AlphabetIndexer,
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let value = m_alphabet_indexer__sections.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_alphabet_indexer__set_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AlphabetIndexer", b"setCursor", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Sets a new cursor as the data set and resets the cache of indices.
/// Docs: <https://developer.android.com/reference/android/widget/AlphabetIndexer#setCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] AlphabetIndexer::set_cursor(
  self : AlphabetIndexer,
  cursor : T,
) -> Unit {
  m_alphabet_indexer__set_cursor.invoke_void_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AlphabetIndexer::cast(
  obj : T,
) -> AlphabetIndexer? {
  @JniRuntime.cast(obj.as_jobject())
}
