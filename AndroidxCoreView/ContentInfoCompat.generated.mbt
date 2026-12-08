///|
/// Holds all the relevant data for a request to `OnReceiveContentListener`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat>
/// java: androidx.core.view.ContentInfoCompat
pub struct ContentInfoCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat with fn from_jobject(obj) {
  ContentInfoCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat with fn static_class_name() {
  Some(b"androidx/core/view/ContentInfoCompat")
}

///|
pub impl Eq for ContentInfoCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentInfoCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentInfoCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentInfoCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentInfoCompat with Eq::{equal, not_equal}

///|
pub extend ContentInfoCompat with Hash::{hash_combine, hash}

///|
pub extend ContentInfoCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentInfoCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentInfoCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentInfoCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentInfoCompat {
  fn as_content_info_compat(Self) -> ContentInfoCompat
}

///|
pub impl IsContentInfoCompat for ContentInfoCompat with fn as_content_info_compat(
  self,
) {
  self
}

///|
pub extend ContentInfoCompat with IsContentInfoCompat::{as_content_info_compat}

///|
pub impl @JavaLang.IsObject for ContentInfoCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentInfoCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#FLAG_CONVERT_TO_PLAIN_TEXT>
pub const ContentInfoCompat_FLAG_CONVERT_TO_PLAIN_TEXT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#SOURCE_APP>
pub const ContentInfoCompat_SOURCE_APP : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#SOURCE_AUTOFILL>
pub const ContentInfoCompat_SOURCE_AUTOFILL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#SOURCE_CLIPBOARD>
pub const ContentInfoCompat_SOURCE_CLIPBOARD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#SOURCE_DRAG_AND_DROP>
pub const ContentInfoCompat_SOURCE_DRAG_AND_DROP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#SOURCE_INPUT_METHOD>
pub const ContentInfoCompat_SOURCE_INPUT_METHOD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#SOURCE_PROCESS_TEXT>
pub const ContentInfoCompat_SOURCE_PROCESS_TEXT : Int32 = 5

///|
let m_content_info_compat__clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"getClip", b"()Landroid/content/ClipData;",
  false,
)

///|
/// The data to be inserted.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#getClip()>
pub fn ContentInfoCompat::clip(
  self : ContentInfoCompat,
) -> @AndroidContent.ClipData {
  let value = m_content_info_compat__clip.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ClipData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ClipData::from_jobject(obj)
  }
}

///|
let m_content_info_compat__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Optional additional metadata.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#getExtras()>
pub fn ContentInfoCompat::extras(
  self : ContentInfoCompat,
) -> @AndroidOs.Bundle? {
  let value = m_content_info_compat__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_content_info_compat__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"getFlags", b"()I", false,
)

///|
/// Optional flags that control the insertion behavior.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#getFlags()>
pub fn ContentInfoCompat::flags(self : ContentInfoCompat) -> Int32 {
  let value = m_content_info_compat__flags.invoke_i32_0(self.0)
  value
}

///|
let m_content_info_compat__link_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"getLinkUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Optional http/https URI for the content that may be provided by the IME.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#getLinkUri()>
pub fn ContentInfoCompat::link_uri(
  self : ContentInfoCompat,
) -> @AndroidNet.Uri? {
  let value = m_content_info_compat__link_uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_info_compat__partition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"partition", b"(Landroidx/core/util/Predicate;)Landroid/util/Pair;",
  false,
)

///|
/// Partitions this content based on the given predicate.
/// signature: (Landroidx/core/util/Predicate<Landroid/content/ClipData$Item;>;)Landroid/util/Pair<Landroidx/core/view/ContentInfoCompat;Landroidx/core/view/ContentInfoCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#partition(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] ContentInfoCompat::partition(
  self : ContentInfoCompat,
  item_predicate : T,
) -> @AndroidUtil.Pair[ContentInfoCompat, ContentInfoCompat] {
  let value = m_content_info_compat__partition.invoke_obj_obj(
    self.0,
    item_predicate.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Pair::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Pair::from_jobject(obj)
  }
}

///|
let m_content_info_compat__partition_content_info_predicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"partition", b"(Landroid/view/ContentInfo;Ljava/util/function/Predicate;)Landroid/util/Pair;",
  true,
)

///|
/// Partitions content based on the given predicate.
/// signature: (Landroid/view/ContentInfo;Ljava/util/function/Predicate<Landroid/content/ClipData$Item;>;)Landroid/util/Pair<Landroid/view/ContentInfo;Landroid/view/ContentInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#partition(android.view.ContentInfo,%20java.util.function.Predicate)>
pub fn[T0 : @AndroidView.IsContentInfo, T1 : @JavaUtilFunction.IsPredicate] ContentInfoCompat::partition_content_info_predicate(
  payload : T0,
  item_predicate : T1,
) -> @AndroidUtil.Pair[@AndroidView.ContentInfo, @AndroidView.ContentInfo] {
  let args = m_content_info_compat__partition_content_info_predicate.borrow_args(
    2,
  )
  let held0 = payload.as_content_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = item_predicate.as_predicate().as_jobject()
  args.set_obj(1, held1)
  let value = m_content_info_compat__partition_content_info_predicate.invoke_static_obj(
    args,
  )
  m_content_info_compat__partition_content_info_predicate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Pair::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Pair::from_jobject(obj)
  }
}

///|
let m_content_info_compat__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"getSource", b"()I", false,
)

///|
/// The source of the operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#getSource()>
pub fn ContentInfoCompat::source(self : ContentInfoCompat) -> Int32 {
  let value = m_content_info_compat__source.invoke_i32_0(self.0)
  value
}

///|
let m_content_info_compat__to_content_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"toContentInfo", b"()Landroid/view/ContentInfo;",
  false,
)

///|
/// Provides the `ContentInfo` represented by this object.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#toContentInfo()>
pub fn ContentInfoCompat::to_content_info(
  self : ContentInfoCompat,
) -> @AndroidView.ContentInfo {
  let value = m_content_info_compat__to_content_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.ContentInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.ContentInfo::from_jobject(obj)
  }
}

///|
let m_content_info_compat__to_content_info_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"toContentInfoCompat", b"(Landroid/view/ContentInfo;)Landroidx/core/view/ContentInfoCompat;",
  true,
)

///|
/// Provides a backward-compatible wrapper for `ContentInfo`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#toContentInfoCompat(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] ContentInfoCompat::to_content_info_compat(
  plat_content_info : T,
) -> ContentInfoCompat {
  let value = m_content_info_compat__to_content_info_compat.invoke_static_obj_obj(
    plat_content_info.as_content_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat::from_jobject(obj)
  }
}

///|
let m_content_info_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat#toString()>
pub fn ContentInfoCompat::to_string_(self : ContentInfoCompat) -> String {
  let value = m_content_info_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentInfoCompat::cast(
  obj : T,
) -> ContentInfoCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
