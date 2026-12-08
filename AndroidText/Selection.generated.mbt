///|
/// Utility class for manipulating cursors and selections in CharSequences.
/// Docs: <https://developer.android.com/reference/android/text/Selection>
/// java: android.text.Selection
pub struct Selection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Selection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Selection with fn from_jobject(obj) {
  Selection(obj)
}

///|
pub impl @JniRuntime.JavaObject for Selection with fn static_class_name() {
  Some(b"android/text/Selection")
}

///|
pub impl Eq for Selection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Selection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Selection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Selection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Selection with Eq::{equal, not_equal}

///|
pub extend Selection with Hash::{hash_combine, hash}

///|
pub extend Selection with Show::{output, to_string}

///|
pub impl @debug.Debug for Selection with fn to_repr(self) {
  @debug.Repr::opaque_("Selection", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Selection with @debug.Debug::{to_repr}

///|
pub(open) trait IsSelection {
  fn as_selection(Self) -> Selection
}

///|
pub impl IsSelection for Selection with fn as_selection(self) {
  self
}

///|
pub extend Selection with IsSelection::{as_selection}

///|
pub impl @JavaLang.IsObject for Selection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Selection with @JavaLang.IsObject::{as_object}

///|
let f_selection__selection_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Selection", b"SELECTION_END", b"Ljava/lang/Object;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Selection#SELECTION_END>
pub fn Selection::get_selection_end_field() -> @JavaLang.Object? {
  match f_selection__selection_end.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let f_selection__selection_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Selection", b"SELECTION_START", b"Ljava/lang/Object;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Selection#SELECTION_START>
pub fn Selection::get_selection_start_field() -> @JavaLang.Object? {
  match f_selection__selection_start.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_selection__extend_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendDown", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the selection end to the buffer offset physically below the current selection end.
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendDown(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::extend_down(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__extend_down.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__extend_down.invoke_static_bool(args)
  m_selection__extend_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__extend_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendLeft", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the selection end to the buffer offset physically to the left of the current selection end.
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendLeft(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::extend_left(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__extend_left.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__extend_left.invoke_static_bool(args)
  m_selection__extend_left.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__extend_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendRight", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the selection end to the buffer offset physically to the right of the current selection end.
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendRight(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::extend_right(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__extend_right.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__extend_right.invoke_static_bool(args)
  m_selection__extend_right.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__extend_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendSelection", b"(Landroid/text/Spannable;I)V",
  true,
)

///|
/// Move the selection edge to offset index.
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendSelection(android.text.Spannable,%20int)>
pub fn[T : IsSpannable] Selection::extend_selection(
  text : T,
  index : Int32,
) -> Unit {
  let args = m_selection__extend_selection.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  m_selection__extend_selection.invoke_static_void(args)
  m_selection__extend_selection.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_selection__extend_to_left_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendToLeftEdge", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendToLeftEdge(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::extend_to_left_edge(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__extend_to_left_edge.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__extend_to_left_edge.invoke_static_bool(args)
  m_selection__extend_to_left_edge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__extend_to_paragraph_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendToParagraphEnd", b"(Landroid/text/Spannable;)Z",
  true,
)

///|
/// Extend the selection to the closest paragraph end offset.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendToParagraphEnd(android.text.Spannable)>
pub fn[T : IsSpannable] Selection::extend_to_paragraph_end(
  text : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_selection__extend_to_paragraph_end.invoke_static_bool_obj(
    text.as_spannable().as_jobject(),
  )
  value
}

///|
pub fn Selection::extend_to_paragraph_end_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_selection__extend_to_paragraph_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendToParagraphStart", b"(Landroid/text/Spannable;)Z",
  true,
)

///|
/// Extend the selection to the closest paragraph start offset.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendToParagraphStart(android.text.Spannable)>
pub fn[T : IsSpannable] Selection::extend_to_paragraph_start(
  text : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_selection__extend_to_paragraph_start.invoke_static_bool_obj(
    text.as_spannable().as_jobject(),
  )
  value
}

///|
pub fn Selection::extend_to_paragraph_start_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_selection__extend_to_right_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendToRightEdge", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendToRightEdge(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::extend_to_right_edge(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__extend_to_right_edge.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__extend_to_right_edge.invoke_static_bool(args)
  m_selection__extend_to_right_edge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__extend_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"extendUp", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the selection end to the buffer offset physically above the current selection end.
/// Docs: <https://developer.android.com/reference/android/text/Selection#extendUp(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::extend_up(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__extend_up.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__extend_up.invoke_static_bool(args)
  m_selection__extend_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__get_selection_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"getSelectionEnd", b"(Ljava/lang/CharSequence;)I",
  true,
)

///|
/// Return the offset of the selection edge or cursor, or -1 if there is no selection or cursor.
/// Docs: <https://developer.android.com/reference/android/text/Selection#getSelectionEnd(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Selection::get_selection_end(
  text : T,
) -> Int32 {
  let value = m_selection__get_selection_end.invoke_static_i32_obj(
    text.to_char_sequence(),
  )
  value
}

///|
let m_selection__get_selection_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"getSelectionStart", b"(Ljava/lang/CharSequence;)I",
  true,
)

///|
/// Return the offset of the selection anchor or cursor, or -1 if there is no selection or cursor.
/// Docs: <https://developer.android.com/reference/android/text/Selection#getSelectionStart(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Selection::get_selection_start(
  text : T,
) -> Int32 {
  let value = m_selection__get_selection_start.invoke_static_i32_obj(
    text.to_char_sequence(),
  )
  value
}

///|
let m_selection__move_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveDown", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the cursor to the buffer offset physically below the current offset, to the end of the buffer if it is on the bottom line but not at the end, or return false if the cursor is already
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveDown(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_down(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__move_down.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_down.invoke_static_bool(args)
  m_selection__move_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__move_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveLeft", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the cursor to the buffer offset physically to the left of the current offset, or return false if the cursor is already at the left edge of the line and there is not another line
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveLeft(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_left(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__move_left.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_left.invoke_static_bool(args)
  m_selection__move_left.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__move_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveRight", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the cursor to the buffer offset physically to the right of the current offset, or return false if the cursor is already at at the right edge of the line and there is not another
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveRight(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_right(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__move_right.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_right.invoke_static_bool(args)
  m_selection__move_right.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__move_to_left_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveToLeftEdge", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveToLeftEdge(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_to_left_edge(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__move_to_left_edge.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_to_left_edge.invoke_static_bool(args)
  m_selection__move_to_left_edge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__move_to_paragraph_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveToParagraphEnd", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the cursor to the closest paragraph end offset.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveToParagraphEnd(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_to_paragraph_end(
  text : T0,
  layout : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_selection__move_to_paragraph_end.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_to_paragraph_end.invoke_static_bool(args)
  m_selection__move_to_paragraph_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Selection::move_to_paragraph_end_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_selection__move_to_paragraph_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveToParagraphStart", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the cusrot to the closest paragraph start offset.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveToParagraphStart(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_to_paragraph_start(
  text : T0,
  layout : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_selection__move_to_paragraph_start.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_to_paragraph_start.invoke_static_bool(args)
  m_selection__move_to_paragraph_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Selection::move_to_paragraph_start_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_selection__move_to_right_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveToRightEdge", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveToRightEdge(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_to_right_edge(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__move_to_right_edge.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_to_right_edge.invoke_static_bool(args)
  m_selection__move_to_right_edge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__move_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"moveUp", b"(Landroid/text/Spannable;Landroid/text/Layout;)Z",
  true,
)

///|
/// Move the cursor to the buffer offset physically above the current offset, to the beginning if it is on the top line but not at the start, or return false if the cursor is already on
/// Docs: <https://developer.android.com/reference/android/text/Selection#moveUp(android.text.Spannable,%20android.text.Layout)>
pub fn[T0 : IsSpannable, T1 : IsLayout] Selection::move_up(
  text : T0,
  layout : T1,
) -> Bool {
  let args = m_selection__move_up.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  let value = m_selection__move_up.invoke_static_bool(args)
  m_selection__move_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_selection__remove_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"removeSelection", b"(Landroid/text/Spannable;)V",
  true,
)

///|
/// Remove the selection or cursor, if any, from the text.
/// Docs: <https://developer.android.com/reference/android/text/Selection#removeSelection(android.text.Spannable)>
pub fn[T : IsSpannable] Selection::remove_selection(text : T) -> Unit {
  m_selection__remove_selection.invoke_static_void_obj(
    text.as_spannable().as_jobject(),
  )
}

///|
let m_selection__select_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"selectAll", b"(Landroid/text/Spannable;)V", true,
)

///|
/// Select the entire text.
/// Docs: <https://developer.android.com/reference/android/text/Selection#selectAll(android.text.Spannable)>
pub fn[T : IsSpannable] Selection::select_all(text : T) -> Unit {
  m_selection__select_all.invoke_static_void_obj(
    text.as_spannable().as_jobject(),
  )
}

///|
let m_selection__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"setSelection", b"(Landroid/text/Spannable;I)V", true,
)

///|
/// Move the cursor to offset index.
/// Docs: <https://developer.android.com/reference/android/text/Selection#setSelection(android.text.Spannable,%20int)>
pub fn[T : IsSpannable] Selection::set_selection(
  text : T,
  index : Int32,
) -> Unit {
  let args = m_selection__set_selection.borrow_args(2)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  m_selection__set_selection.invoke_static_void(args)
  m_selection__set_selection.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_selection__set_selection_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Selection", b"setSelection", b"(Landroid/text/Spannable;II)V", true,
)

///|
/// Set the selection anchor to start and the selection edge to stop.
/// Docs: <https://developer.android.com/reference/android/text/Selection#setSelection(android.text.Spannable,%20int,%20int)>
pub fn[T : IsSpannable] Selection::set_selection_int(
  text : T,
  start : Int32,
  stop : Int32,
) -> Unit {
  let args = m_selection__set_selection_int.borrow_args(3)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, stop)
  m_selection__set_selection_int.invoke_static_void(args)
  m_selection__set_selection_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Selection::cast(obj : T) -> Selection? {
  @JniRuntime.cast(obj.as_jobject())
}
