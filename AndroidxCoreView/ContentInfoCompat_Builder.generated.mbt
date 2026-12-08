///|
/// Builder for `ContentInfoCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder>
/// java: androidx.core.view.ContentInfoCompat$Builder
pub struct ContentInfoCompat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Builder with fn from_jobject(
  obj,
) {
  ContentInfoCompat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Builder with fn static_class_name() {
  Some(b"androidx/core/view/ContentInfoCompat$Builder")
}

///|
pub impl Eq for ContentInfoCompat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentInfoCompat_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentInfoCompat_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentInfoCompat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentInfoCompat_Builder with Eq::{equal, not_equal}

///|
pub extend ContentInfoCompat_Builder with Hash::{hash_combine, hash}

///|
pub extend ContentInfoCompat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentInfoCompat_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentInfoCompat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentInfoCompat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentInfoCompat_Builder {
  fn as_content_info_compat_builder(Self) -> ContentInfoCompat_Builder
}

///|
pub impl IsContentInfoCompat_Builder for ContentInfoCompat_Builder with fn as_content_info_compat_builder(
  self,
) {
  self
}

///|
pub extend ContentInfoCompat_Builder with IsContentInfoCompat_Builder::{
  as_content_info_compat_builder,
}

///|
pub impl @JavaLang.IsObject for ContentInfoCompat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentInfoCompat_Builder with @JavaLang.IsObject::{as_object}

///|
let m_content_info_compat_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"build", b"()Landroidx/core/view/ContentInfoCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#build()>
pub fn ContentInfoCompat_Builder::build(
  self : ContentInfoCompat_Builder,
) -> ContentInfoCompat {
  let value = m_content_info_compat_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat::from_jobject(obj)
  }
}

///|
let m_content_info_compat_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"<init>", b"(Landroidx/core/view/ContentInfoCompat;)V",
  false,
)

///|
/// Creates a new builder initialized with the data from the given object (shallow copy).
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#Builder(androidx.core.view.ContentInfoCompat)>
pub fn[T : IsContentInfoCompat] ContentInfoCompat_Builder::new(
  other : T,
) -> ContentInfoCompat_Builder {
  let made = m_content_info_compat_builder__new.invoke_new_obj(
    other.as_content_info_compat().as_jobject(),
  )
  match made {
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_info_compat_builder__new_clip_data_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"<init>", b"(Landroid/content/ClipData;I)V",
  false,
)

///|
/// Creates a new builder.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#Builder(android.content.ClipData,%20int)>
pub fn[T : @AndroidContent.IsClipData] ContentInfoCompat_Builder::new_clip_data_int(
  clip : T,
  source : Int32,
) -> ContentInfoCompat_Builder {
  let args = m_content_info_compat_builder__new_clip_data_int.borrow_args(2)
  let held0 = clip.as_clip_data().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, source)
  let made = m_content_info_compat_builder__new_clip_data_int.invoke_new(args)
  m_content_info_compat_builder__new_clip_data_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_info_compat_builder__set_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"setClip", b"(Landroid/content/ClipData;)Landroidx/core/view/ContentInfoCompat$Builder;",
  false,
)

///|
/// Sets the data to be inserted.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#setClip(android.content.ClipData)>
pub fn[T : @AndroidContent.IsClipData] ContentInfoCompat_Builder::set_clip(
  self : ContentInfoCompat_Builder,
  clip : T,
) -> ContentInfoCompat_Builder {
  let value = m_content_info_compat_builder__set_clip.invoke_obj_obj(
    self.0,
    clip.as_clip_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
  }
}

///|
let m_content_info_compat_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroidx/core/view/ContentInfoCompat$Builder;",
  false,
)

///|
/// Sets additional metadata.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentInfoCompat_Builder::set_extras(
  self : ContentInfoCompat_Builder,
  extras : T?,
) -> ContentInfoCompat_Builder {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_content_info_compat_builder__set_extras.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
  }
}

///|
let m_content_info_compat_builder__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"setFlags", b"(I)Landroidx/core/view/ContentInfoCompat$Builder;",
  false,
)

///|
/// Sets flags that control content insertion behavior.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#setFlags(int)>
pub fn ContentInfoCompat_Builder::set_flags(
  self : ContentInfoCompat_Builder,
  flags : Int32,
) -> ContentInfoCompat_Builder {
  let value = m_content_info_compat_builder__set_flags.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
  }
}

///|
let m_content_info_compat_builder__set_link_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"setLinkUri", b"(Landroid/net/Uri;)Landroidx/core/view/ContentInfoCompat$Builder;",
  false,
)

///|
/// Sets the http/https URI for the content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#setLinkUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentInfoCompat_Builder::set_link_uri(
  self : ContentInfoCompat_Builder,
  link_uri : T?,
) -> ContentInfoCompat_Builder {
  let held0 = match link_uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_content_info_compat_builder__set_link_uri.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
  }
}

///|
let m_content_info_compat_builder__set_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ContentInfoCompat$Builder", b"setSource", b"(I)Landroidx/core/view/ContentInfoCompat$Builder;",
  false,
)

///|
/// Sets the source of the operation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Builder#setSource(int)>
pub fn ContentInfoCompat_Builder::set_source(
  self : ContentInfoCompat_Builder,
  source : Int32,
) -> ContentInfoCompat_Builder {
  let value = m_content_info_compat_builder__set_source.invoke_obj_i32(
    self.0,
    source,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentInfoCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentInfoCompat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentInfoCompat_Builder::cast(
  obj : T,
) -> ContentInfoCompat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
