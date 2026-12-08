///|
/// `Builder` is used to build instances of `Locale` from values configured by the setters.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder>
/// java: java.util.Locale$Builder
pub struct Locale_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Locale_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Locale_Builder with fn from_jobject(obj) {
  Locale_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Locale_Builder with fn static_class_name() {
  Some(b"java/util/Locale$Builder")
}

///|
pub impl Eq for Locale_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Locale_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Locale_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Locale_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Locale_Builder with Eq::{equal, not_equal}

///|
pub extend Locale_Builder with Hash::{hash_combine, hash}

///|
pub extend Locale_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Locale_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Locale_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Locale_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocale_Builder {
  fn as_locale_builder(Self) -> Locale_Builder
}

///|
pub impl IsLocale_Builder for Locale_Builder with fn as_locale_builder(self) {
  self
}

///|
pub extend Locale_Builder with IsLocale_Builder::{as_locale_builder}

///|
pub impl @JavaLang.IsObject for Locale_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Locale_Builder with @JavaLang.IsObject::{as_object}

///|
let m_locale_builder__add_unicode_locale_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"addUnicodeLocaleAttribute", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Adds a unicode locale attribute, if not already present, otherwise has no effect.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#addUnicodeLocaleAttribute(java.lang.String)>
pub fn Locale_Builder::add_unicode_locale_attribute(
  self : Locale_Builder,
  attribute : String,
) -> Locale_Builder {
  let args = m_locale_builder__add_unicode_locale_attribute.borrow_args(1)
  args.set_string(0, attribute)
  let value = m_locale_builder__add_unicode_locale_attribute.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_builder__add_unicode_locale_attribute.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"build", b"()Ljava/util/Locale;", false,
)

///|
/// Returns an instance of `Locale` created from the fields set on this builder.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#build()>
pub fn Locale_Builder::build(self : Locale_Builder) -> Locale {
  let value = m_locale_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale::from_jobject(obj)
  }
}

///|
let m_locale_builder__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"clear", b"()Ljava/util/Locale$Builder;", false,
)

///|
/// Resets the builder to its initial, empty state.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#clear()>
pub fn Locale_Builder::clear(self : Locale_Builder) -> Locale_Builder {
  let value = m_locale_builder__clear.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__clear_extensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"clearExtensions", b"()Ljava/util/Locale$Builder;",
  false,
)

///|
/// Resets the extensions to their initial, empty state.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#clearExtensions()>
pub fn Locale_Builder::clear_extensions(
  self : Locale_Builder,
) -> Locale_Builder {
  let value = m_locale_builder__clear_extensions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs an empty Builder.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#Builder()>
pub fn Locale_Builder::new() -> Locale_Builder {
  let made = m_locale_builder__new.invoke_new_0()
  match made {
    Some(obj) => Locale_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_builder__remove_unicode_locale_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"removeUnicodeLocaleAttribute", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Removes a unicode locale attribute, if present, otherwise has no effect.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#removeUnicodeLocaleAttribute(java.lang.String)>
pub fn Locale_Builder::remove_unicode_locale_attribute(
  self : Locale_Builder,
  attribute : String,
) -> Locale_Builder {
  let args = m_locale_builder__remove_unicode_locale_attribute.borrow_args(1)
  args.set_string(0, attribute)
  let value = m_locale_builder__remove_unicode_locale_attribute.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_builder__remove_unicode_locale_attribute.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setExtension", b"(CLjava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Sets the extension for the given key.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setExtension(char,%20java.lang.String)>
pub fn Locale_Builder::set_extension(
  self : Locale_Builder,
  key : UInt16,
  value : String?,
) -> Locale_Builder {
  let args = m_locale_builder__set_extension.borrow_args(2)
  args.set_u16(0, key)
  args.set_string_opt(1, value)
  let value = m_locale_builder__set_extension.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_builder__set_extension.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setLanguage", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Sets the language. If `language` is the empty string or null, the language in this `Builder` is removed.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setLanguage(java.lang.String)>
pub fn Locale_Builder::set_language(
  self : Locale_Builder,
  language : String?,
) -> Locale_Builder {
  let args = m_locale_builder__set_language.borrow_args(1)
  args.set_string_opt(0, language)
  let value = m_locale_builder__set_language.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_builder__set_language.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_language_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setLanguageTag", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Resets the Builder to match the provided IETF BCP 47 language tag.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setLanguageTag(java.lang.String)>
pub fn Locale_Builder::set_language_tag(
  self : Locale_Builder,
  language_tag : String,
) -> Locale_Builder {
  let args = m_locale_builder__set_language_tag.borrow_args(1)
  args.set_string(0, language_tag)
  let value = m_locale_builder__set_language_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_builder__set_language_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setLocale", b"(Ljava/util/Locale;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Resets the `Builder` to match the provided `locale`.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setLocale(java.util.Locale)>
pub fn[T : IsLocale] Locale_Builder::set_locale(
  self : Locale_Builder,
  locale : T,
) -> Locale_Builder {
  let value = m_locale_builder__set_locale.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setRegion", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Sets the region. If region is null or the empty string, the region in this `Builder` is removed.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setRegion(java.lang.String)>
pub fn Locale_Builder::set_region(
  self : Locale_Builder,
  region : String?,
) -> Locale_Builder {
  let args = m_locale_builder__set_region.borrow_args(1)
  args.set_string_opt(0, region)
  let value = m_locale_builder__set_region.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_builder__set_region.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setScript", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Sets the script. If `script` is null or the empty string, the script in this `Builder` is removed.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setScript(java.lang.String)>
pub fn Locale_Builder::set_script(
  self : Locale_Builder,
  script : String?,
) -> Locale_Builder {
  let args = m_locale_builder__set_script.borrow_args(1)
  args.set_string_opt(0, script)
  let value = m_locale_builder__set_script.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_builder__set_script.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_unicode_locale_keyword : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setUnicodeLocaleKeyword", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Sets the Unicode locale keyword type for the given key.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setUnicodeLocaleKeyword(java.lang.String,%20java.lang.String)>
pub fn Locale_Builder::set_unicode_locale_keyword(
  self : Locale_Builder,
  key : String,
  type_ : String?,
) -> Locale_Builder {
  let args = m_locale_builder__set_unicode_locale_keyword.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, type_)
  let value = m_locale_builder__set_unicode_locale_keyword.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_builder__set_unicode_locale_keyword.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
let m_locale_builder__set_variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Builder", b"setVariant", b"(Ljava/lang/String;)Ljava/util/Locale$Builder;",
  false,
)

///|
/// Sets the variant. If variant is null or the empty string, the variant in this `Builder` is removed.
/// Docs: <https://developer.android.com/reference/java/util/Locale.Builder#setVariant(java.lang.String)>
pub fn Locale_Builder::set_variant(
  self : Locale_Builder,
  variant : String?,
) -> Locale_Builder {
  let args = m_locale_builder__set_variant.borrow_args(1)
  args.set_string_opt(0, variant)
  let value = m_locale_builder__set_variant.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_builder__set_variant.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Locale_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Locale_Builder::cast(
  obj : T,
) -> Locale_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
