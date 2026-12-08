///|
/// QpOffsetRect constitutes the metadata required for encoding a region of interest in an image or a video frame.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat.QpOffsetRect>
/// java: android.media.MediaFormat$QpOffsetRect
pub struct MediaFormat_QpOffsetRect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaFormat_QpOffsetRect with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaFormat_QpOffsetRect with fn from_jobject(
  obj,
) {
  MediaFormat_QpOffsetRect(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaFormat_QpOffsetRect with fn static_class_name() {
  Some(b"android/media/MediaFormat$QpOffsetRect")
}

///|
pub impl Eq for MediaFormat_QpOffsetRect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaFormat_QpOffsetRect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaFormat_QpOffsetRect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaFormat_QpOffsetRect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaFormat_QpOffsetRect with Eq::{equal, not_equal}

///|
pub extend MediaFormat_QpOffsetRect with Hash::{hash_combine, hash}

///|
pub extend MediaFormat_QpOffsetRect with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaFormat_QpOffsetRect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaFormat_QpOffsetRect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaFormat_QpOffsetRect with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaFormat_QpOffsetRect {
  fn as_media_format_qp_offset_rect(Self) -> MediaFormat_QpOffsetRect
}

///|
pub impl IsMediaFormat_QpOffsetRect for MediaFormat_QpOffsetRect with fn as_media_format_qp_offset_rect(
  self,
) {
  self
}

///|
pub extend MediaFormat_QpOffsetRect with IsMediaFormat_QpOffsetRect::{
  as_media_format_qp_offset_rect,
}

///|
pub impl @JavaLang.IsObject for MediaFormat_QpOffsetRect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaFormat_QpOffsetRect with @JavaLang.IsObject::{as_object}

///|
let m_media_format_qp_offset_rect__flatten_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat$QpOffsetRect", b"flattenToString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat.QpOffsetRect#flattenToString()>
pub fn MediaFormat_QpOffsetRect::flatten_to_string(
  self : MediaFormat_QpOffsetRect,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_format_qp_offset_rect__flatten_to_string.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaFormat_QpOffsetRect::flatten_to_string_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_format_qp_offset_rect__flatten_to_string_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat$QpOffsetRect", b"flattenToString", b"(Ljava/util/List;)Ljava/lang/String;",
  true,
)

///|
/// signature: (Ljava/util/List<Landroid/media/MediaFormat$QpOffsetRect;>;)Ljava/lang/String;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat.QpOffsetRect#flattenToString(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaFormat_QpOffsetRect::flatten_to_string_list(
  qp_offset_rects : T,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_format_qp_offset_rect__flatten_to_string_list.invoke_static_string_obj(
    qp_offset_rects.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaFormat_QpOffsetRect::flatten_to_string_list_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_format_qp_offset_rect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat$QpOffsetRect", b"<init>", b"(Landroid/graphics/Rect;I)V",
  false,
)

///|
/// Create a new region of interest with the specified coordinates and qpOffset.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat.QpOffsetRect#QpOffsetRect(android.graphics.Rect,%20int)>
pub fn[T : @AndroidGraphics.IsRect] MediaFormat_QpOffsetRect::new(
  contour : T,
  qp_offset : Int32,
) -> MediaFormat_QpOffsetRect raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_media_format_qp_offset_rect__new.borrow_args(2)
  let held0 = contour.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, qp_offset)
  let made = m_media_format_qp_offset_rect__new.invoke_new(args)
  m_media_format_qp_offset_rect__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MediaFormat_QpOffsetRect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaFormat_QpOffsetRect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaFormat_QpOffsetRect::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_format_qp_offset_rect__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFormat$QpOffsetRect", b"set", b"(Landroid/graphics/Rect;I)V",
  false,
)

///|
/// Update the region of interest information with the specified coordinates and qpOffset
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFormat.QpOffsetRect#set(android.graphics.Rect,%20int)>
pub fn[T : @AndroidGraphics.IsRect] MediaFormat_QpOffsetRect::set(
  self : MediaFormat_QpOffsetRect,
  contour : T,
  qp_offset : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_format_qp_offset_rect__set.invoke_void_obj_i32(
    self.0,
    contour.as_rect().as_jobject(),
    qp_offset,
  )
}

///|
pub fn MediaFormat_QpOffsetRect::set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaFormat_QpOffsetRect::cast(
  obj : T,
) -> MediaFormat_QpOffsetRect? {
  @JniRuntime.cast(obj.as_jobject())
}
