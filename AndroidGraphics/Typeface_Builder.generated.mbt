///|
/// A builder class for creating new Typeface instance.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder>
/// java: android.graphics.Typeface$Builder
pub struct Typeface_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Typeface_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Typeface_Builder with fn from_jobject(obj) {
  Typeface_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Typeface_Builder with fn static_class_name() {
  Some(b"android/graphics/Typeface$Builder")
}

///|
pub impl Eq for Typeface_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Typeface_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Typeface_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Typeface_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Typeface_Builder with Eq::{equal, not_equal}

///|
pub extend Typeface_Builder with Hash::{hash_combine, hash}

///|
pub extend Typeface_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Typeface_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Typeface_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Typeface_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeface_Builder {
  fn as_typeface_builder(Self) -> Typeface_Builder
}

///|
pub impl IsTypeface_Builder for Typeface_Builder with fn as_typeface_builder(
  self,
) {
  self
}

///|
pub extend Typeface_Builder with IsTypeface_Builder::{as_typeface_builder}

///|
pub impl @JavaLang.IsObject for Typeface_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Typeface_Builder with @JavaLang.IsObject::{as_object}

///|
let m_typeface_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"build", b"()Landroid/graphics/Typeface;",
  false,
)

///|
/// Generates new Typeface from specified configuration.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#build()>
pub fn Typeface_Builder::build(self : Typeface_Builder) -> Typeface? {
  let value = m_typeface_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_typeface_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Constructs a builder with a file path.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#Builder(java.io.File)>
pub fn[T : @JavaIo.IsFile] Typeface_Builder::new(path : T) -> Typeface_Builder {
  let made = m_typeface_builder__new.invoke_new_obj(path.as_file().as_jobject())
  match made {
    Some(obj) => Typeface_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_builder__new_asset_manager_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"<init>", b"(Landroid/content/res/AssetManager;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a builder from an asset manager and a file path in an asset directory.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#Builder(android.content.res.AssetManager,%20java.lang.String)>
pub fn[T : @AndroidContentRes.IsAssetManager] Typeface_Builder::new_asset_manager_string(
  asset_manager : T,
  path : String,
) -> Typeface_Builder {
  let args = m_typeface_builder__new_asset_manager_string.borrow_args(2)
  let held0 = asset_manager.as_asset_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, path)
  let made = m_typeface_builder__new_asset_manager_string.invoke_new(args)
  args.drop_locals()
  m_typeface_builder__new_asset_manager_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Typeface_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_builder__new_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"<init>", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Constructs a builder with a file descriptor.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#Builder(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] Typeface_Builder::new_file_descriptor(
  fd : T,
) -> Typeface_Builder {
  let made = m_typeface_builder__new_file_descriptor.invoke_new_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => Typeface_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a builder with a file path.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#Builder(java.lang.String)>
pub fn Typeface_Builder::new_string(path : String) -> Typeface_Builder {
  let args = m_typeface_builder__new_string.borrow_args(1)
  args.set_string(0, path)
  let made = m_typeface_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_typeface_builder__new_string.release_args()
  match made {
    Some(obj) => Typeface_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typeface_builder__set_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"setFallback", b"(Ljava/lang/String;)Landroid/graphics/Typeface$Builder;",
  false,
)

///|
/// Sets a fallback family name.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#setFallback(java.lang.String)>
pub fn Typeface_Builder::set_fallback(
  self : Typeface_Builder,
  family_name : String?,
) -> Typeface_Builder {
  let args = m_typeface_builder__set_fallback.borrow_args(1)
  args.set_string_opt(0, family_name)
  let value = m_typeface_builder__set_fallback.invoke_obj(self.0, args)
  args.drop_locals()
  m_typeface_builder__set_fallback.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_Builder::from_jobject(obj)
  }
}

///|
let m_typeface_builder__set_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"setFontVariationSettings", b"(Ljava/lang/String;)Landroid/graphics/Typeface$Builder;",
  false,
)

///|
/// Sets a font variation settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#setFontVariationSettings(java.lang.String)>
pub fn Typeface_Builder::set_font_variation_settings(
  self : Typeface_Builder,
  variation_settings : String?,
) -> Typeface_Builder {
  let args = m_typeface_builder__set_font_variation_settings.borrow_args(1)
  args.set_string_opt(0, variation_settings)
  let value = m_typeface_builder__set_font_variation_settings.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_typeface_builder__set_font_variation_settings.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_Builder::from_jobject(obj)
  }
}

///|
let m_typeface_builder__set_font_variation_settings_array_font_variation_axis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"setFontVariationSettings", b"([Landroid/graphics/fonts/FontVariationAxis;)Landroid/graphics/Typeface$Builder;",
  false,
)

///|
/// Sets a font variation settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#setFontVariationSettings(android.graphics.fonts.FontVariationAxis[])>
pub fn Typeface_Builder::set_font_variation_settings_array_font_variation_axis(
  self : Typeface_Builder,
  axes : @JniRuntime.JObjectArray[@JniRuntime.JObject]?,
) -> Typeface_Builder {
  let held0 = match axes {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_typeface_builder__set_font_variation_settings_array_font_variation_axis.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_Builder::from_jobject(obj)
  }
}

///|
let m_typeface_builder__set_italic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"setItalic", b"(Z)Landroid/graphics/Typeface$Builder;",
  false,
)

///|
/// Sets italic information of the font.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#setItalic(boolean)>
pub fn Typeface_Builder::set_italic(
  self : Typeface_Builder,
  italic : Bool,
) -> Typeface_Builder {
  let args = m_typeface_builder__set_italic.borrow_args(1)
  args.set_bool(0, italic)
  let value = m_typeface_builder__set_italic.invoke_obj(self.0, args)
  m_typeface_builder__set_italic.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_Builder::from_jobject(obj)
  }
}

///|
let m_typeface_builder__set_ttc_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"setTtcIndex", b"(I)Landroid/graphics/Typeface$Builder;",
  false,
)

///|
/// Sets an index of the font collection.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#setTtcIndex(int)>
pub fn Typeface_Builder::set_ttc_index(
  self : Typeface_Builder,
  ttc_index : Int32,
) -> Typeface_Builder {
  let value = m_typeface_builder__set_ttc_index.invoke_obj_i32(
    self.0,
    ttc_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_Builder::from_jobject(obj)
  }
}

///|
let m_typeface_builder__set_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Typeface$Builder", b"setWeight", b"(I)Landroid/graphics/Typeface$Builder;",
  false,
)

///|
/// Sets weight of the font.
/// Docs: <https://developer.android.com/reference/android/graphics/Typeface.Builder#setWeight(int)>
pub fn Typeface_Builder::set_weight(
  self : Typeface_Builder,
  weight : Int32,
) -> Typeface_Builder {
  let value = m_typeface_builder__set_weight.invoke_obj_i32(self.0, weight)
  match value {
    None => {
      @JniRuntime.abort_null()
      Typeface_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Typeface_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Typeface_Builder::cast(
  obj : T,
) -> Typeface_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
