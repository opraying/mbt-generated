///|
/// Interface that may implemented on `Adapter`s to enable fast scrolling between sections of an `AbsListView`.
/// Docs: <https://developer.android.com/reference/android/widget/SectionIndexer>
/// java: android.widget.SectionIndexer
pub struct SectionIndexer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SectionIndexer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SectionIndexer with fn from_jobject(obj) {
  SectionIndexer(obj)
}

///|
pub impl @JniRuntime.JavaObject for SectionIndexer with fn static_class_name() {
  Some(b"android/widget/SectionIndexer")
}

///|
pub impl Eq for SectionIndexer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SectionIndexer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SectionIndexer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SectionIndexer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SectionIndexer with Eq::{equal, not_equal}

///|
pub extend SectionIndexer with Hash::{hash_combine, hash}

///|
pub extend SectionIndexer with Show::{output, to_string}

///|
pub impl @debug.Debug for SectionIndexer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SectionIndexer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SectionIndexer with @debug.Debug::{to_repr}

///|
pub(open) trait IsSectionIndexer {
  fn as_section_indexer(Self) -> SectionIndexer
}

///|
pub impl IsSectionIndexer for SectionIndexer with fn as_section_indexer(self) {
  self
}

///|
pub extend SectionIndexer with IsSectionIndexer::{as_section_indexer}

///|
pub impl @JavaLang.IsObject for SectionIndexer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SectionIndexer with @JavaLang.IsObject::{as_object}

///|
let m_section_indexer__get_position_for_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SectionIndexer", b"getPositionForSection", b"(I)I", false,
)

///|
/// Given the index of a section within the array of section objects, returns the starting position of that section within the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/SectionIndexer#getPositionForSection(int)>
pub fn SectionIndexer::get_position_for_section(
  self : SectionIndexer,
  section_index : Int32,
) -> Int32 {
  let value = m_section_indexer__get_position_for_section.invoke_i32_i32(
    self.0,
    section_index,
  )
  value
}

///|
let m_section_indexer__get_section_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SectionIndexer", b"getSectionForPosition", b"(I)I", false,
)

///|
/// Given a position within the adapter, returns the index of the corresponding section within the array of section objects.
/// Docs: <https://developer.android.com/reference/android/widget/SectionIndexer#getSectionForPosition(int)>
pub fn SectionIndexer::get_section_for_position(
  self : SectionIndexer,
  position : Int32,
) -> Int32 {
  let value = m_section_indexer__get_section_for_position.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_section_indexer__sections : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SectionIndexer", b"getSections", b"()[Ljava/lang/Object;", false,
)

///|
/// Returns an array of objects representing sections of the list.
/// Docs: <https://developer.android.com/reference/android/widget/SectionIndexer#getSections()>
pub fn SectionIndexer::sections(
  self : SectionIndexer,
) -> @JniRuntime.JObjectArray[@JavaLang.Object]? {
  let value = m_section_indexer__sections.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SectionIndexer::cast(
  obj : T,
) -> SectionIndexer? {
  @JniRuntime.cast(obj.as_jobject())
}
