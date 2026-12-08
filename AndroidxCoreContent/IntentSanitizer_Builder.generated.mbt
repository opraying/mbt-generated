///|
/// General strategy of building is to only offer additive or operations that are chained together.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder>
/// java: androidx.core.content.IntentSanitizer$Builder
pub struct IntentSanitizer_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSanitizer_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSanitizer_Builder with fn from_jobject(
  obj,
) {
  IntentSanitizer_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSanitizer_Builder with fn static_class_name() {
  Some(b"androidx/core/content/IntentSanitizer$Builder")
}

///|
pub impl Eq for IntentSanitizer_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSanitizer_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSanitizer_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSanitizer_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSanitizer_Builder with Eq::{equal, not_equal}

///|
pub extend IntentSanitizer_Builder with Hash::{hash_combine, hash}

///|
pub extend IntentSanitizer_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSanitizer_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSanitizer_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSanitizer_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSanitizer_Builder {
  fn as_intent_sanitizer_builder(Self) -> IntentSanitizer_Builder
}

///|
pub impl IsIntentSanitizer_Builder for IntentSanitizer_Builder with fn as_intent_sanitizer_builder(
  self,
) {
  self
}

///|
pub extend IntentSanitizer_Builder with IsIntentSanitizer_Builder::{
  as_intent_sanitizer_builder,
}

///|
pub impl @JavaLang.IsObject for IntentSanitizer_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSanitizer_Builder with @JavaLang.IsObject::{as_object}

///|
let m_intent_sanitizer_builder__allow_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowAction", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a filter for allowed actions.
/// signature: (Landroidx/core/util/Predicate<Ljava/lang/String;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowAction(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_action(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_action.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_action_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowAction", b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add an action to the list of allowed actions.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowAction(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_action_string(
  self : IntentSanitizer_Builder,
  action : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_action_string.borrow_args(1)
  args.set_string(0, action)
  let value = m_intent_sanitizer_builder__allow_action_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_action_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_any_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowAnyComponent", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allow any components.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowAnyComponent()>
pub fn IntentSanitizer_Builder::allow_any_component(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_any_component.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowCategory", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a filter for allowed categories.
/// signature: (Landroidx/core/util/Predicate<Ljava/lang/String;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowCategory(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_category(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_category.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_category_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowCategory", b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a category to the allowed category list.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowCategory(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_category_string(
  self : IntentSanitizer_Builder,
  category : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_category_string.borrow_args(1)
  args.set_string(0, category)
  let value = m_intent_sanitizer_builder__allow_category_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_category_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_clip_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowClipData", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows clipData that passes the given filter.
/// signature: (Landroidx/core/util/Predicate<Landroid/content/ClipData;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowClipData(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_clip_data(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_clip_data.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_clip_data_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowClipDataText", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows clipData that contains text.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowClipDataText()>
pub fn IntentSanitizer_Builder::allow_clip_data_text(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_clip_data_text.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_clip_data_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowClipDataUri", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows clipData whose items URIs pass the given URI filter.
/// signature: (Landroidx/core/util/Predicate<Landroid/net/Uri;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowClipDataUri(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_clip_data_uri(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_clip_data_uri.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_clip_data_uri_with_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowClipDataUriWithAuthority",
  b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;", false,
)

///|
/// Allows clipData whose items URIs authorities match the given authority.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowClipDataUriWithAuthority(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_clip_data_uri_with_authority(
  self : IntentSanitizer_Builder,
  authority : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_clip_data_uri_with_authority.borrow_args(
    1,
  )
  args.set_string(0, authority)
  let value = m_intent_sanitizer_builder__allow_clip_data_uri_with_authority.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_clip_data_uri_with_authority.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowComponent", b"(Landroid/content/ComponentName;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a component to the allowed components list.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowComponent(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] IntentSanitizer_Builder::allow_component(
  self : IntentSanitizer_Builder,
  component : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_component.invoke_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_component_predicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowComponent", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a filter for allowed components.
/// signature: (Landroidx/core/util/Predicate<Landroid/content/ComponentName;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowComponent(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_component_predicate(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_component_predicate.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_component_with_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowComponentWithPackage",
  b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;", false,
)

///|
/// Allow any component under the specified package.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowComponentWithPackage(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_component_with_package(
  self : IntentSanitizer_Builder,
  package_name : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_component_with_package.borrow_args(
    1,
  )
  args.set_string(0, package_name)
  let value = m_intent_sanitizer_builder__allow_component_with_package.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_component_with_package.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowData", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allow data that passes the filter test.
/// signature: (Landroidx/core/util/Predicate<Landroid/net/Uri;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowData(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_data(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_data.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_data_with_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowDataWithAuthority", b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Convenient method to allow all data whose URI authority equals to the given.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowDataWithAuthority(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_data_with_authority(
  self : IntentSanitizer_Builder,
  authority : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_data_with_authority.borrow_args(
    1,
  )
  args.set_string(0, authority)
  let value = m_intent_sanitizer_builder__allow_data_with_authority.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_data_with_authority.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtra", b"(Ljava/lang/String;Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows an extra member whose key matches the given key and whose value passes the filter test.
/// signature: (Ljava/lang/String;Landroidx/core/util/Predicate<Ljava/lang/Object;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtra(java.lang.String,%20androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_extra(
  self : IntentSanitizer_Builder,
  key : String,
  filter : T,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_extra.borrow_args(2)
  args.set_string(0, key)
  let held1 = filter.as_predicate().as_jobject()
  args.set_obj(1, held1)
  let value = m_intent_sanitizer_builder__allow_extra.invoke_obj(self.0, args)
  args.drop_locals()
  m_intent_sanitizer_builder__allow_extra.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtra", b"(Ljava/lang/String;Ljava/lang/Class;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows an extra member whose key and type of value matches the given.
/// signature: (Ljava/lang/String;Ljava/lang/Class<*>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtra(java.lang.String,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] IntentSanitizer_Builder::allow_extra_class(
  self : IntentSanitizer_Builder,
  key : String,
  clazz : T,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_extra_class.borrow_args(2)
  args.set_string(0, key)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_intent_sanitizer_builder__allow_extra_class.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_extra_class.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra_class_predicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtra", b"(Ljava/lang/String;Ljava/lang/Class;Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows an extra member whose key matches the given key and whose value is of the type of the given clazz and passes the value filter.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/String;Ljava/lang/Class<TT;>;Landroidx/core/util/Predicate<TT;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtra(java.lang.String,%20java.lang.Class,%20androidx.core.util.Predicate)>
pub fn[T1 : @JavaLang.IsClass, T2 : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_extra_class_predicate(
  self : IntentSanitizer_Builder,
  key : String,
  clazz : T1,
  value_filter : T2,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_extra_class_predicate.borrow_args(
    3,
  )
  args.set_string(0, key)
  let held1 = clazz.as_class().as_jobject()
  args.set_obj(1, held1)
  let held2 = value_filter.as_predicate().as_jobject()
  args.set_obj(2, held2)
  let value = m_intent_sanitizer_builder__allow_extra_class_predicate.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_extra_class_predicate.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtraOutput", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows an extra member with the key MediaStore.EXTRA_OUTPUT.
/// signature: (Landroidx/core/util/Predicate<Landroid/net/Uri;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtraOutput(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_extra_output(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_extra_output.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra_output_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtraOutput", b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows an extra member with the key MediaStore.EXTRA_OUTPUT.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtraOutput(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_extra_output_string(
  self : IntentSanitizer_Builder,
  uri_authority : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_extra_output_string.borrow_args(
    1,
  )
  args.set_string(0, uri_authority)
  let value = m_intent_sanitizer_builder__allow_extra_output_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_extra_output_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtraStream", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows an extra member with the key Intent.EXTRA_STREAM.
/// signature: (Landroidx/core/util/Predicate<Landroid/net/Uri;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtraStream(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_extra_stream(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_extra_stream.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_extra_stream_uri_with_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowExtraStreamUriWithAuthority",
  b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;", false,
)

///|
/// Allows an extra member with the key Intent.EXTRA_STREAM.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowExtraStreamUriWithAuthority(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_extra_stream_uri_with_authority(
  self : IntentSanitizer_Builder,
  uri_authority : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_extra_stream_uri_with_authority.borrow_args(
    1,
  )
  args.set_string(0, uri_authority)
  let value = m_intent_sanitizer_builder__allow_extra_stream_uri_with_authority.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_extra_stream_uri_with_authority.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowFlags", b"(I)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Sets allowed flags. This method can be called multiple times and the result is additive.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowFlags(int)>
pub fn IntentSanitizer_Builder::allow_flags(
  self : IntentSanitizer_Builder,
  flags : Int32,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_flags.invoke_obj_i32(
    self.0,
    flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_history_stack_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowHistoryStackFlags", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Adds all history stack flags into the allowed flags set.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowHistoryStackFlags()>
pub fn IntentSanitizer_Builder::allow_history_stack_flags(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_history_stack_flags.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowIdentifier", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allows any identifier.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowIdentifier()>
pub fn IntentSanitizer_Builder::allow_identifier(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_identifier.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowPackage", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a filter for allowed packages.
/// signature: (Landroidx/core/util/Predicate<Ljava/lang/String;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowPackage(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_package(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_package.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_package_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowPackage", b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a package to the allowed packages.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowPackage(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_package_string(
  self : IntentSanitizer_Builder,
  package_name : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_package_string.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_intent_sanitizer_builder__allow_package_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_package_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_receiver_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowReceiverFlags", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Adds all receiver flags into the allowed flags set.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowReceiverFlags()>
pub fn IntentSanitizer_Builder::allow_receiver_flags(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_receiver_flags.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowSelector", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allow any selector.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowSelector()>
pub fn IntentSanitizer_Builder::allow_selector(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_selector.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_source_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowSourceBounds", b"()Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Allow any source bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowSourceBounds()>
pub fn IntentSanitizer_Builder::allow_source_bounds(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_source_bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowType", b"(Landroidx/core/util/Predicate;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a filter for allowed data types.
/// signature: (Landroidx/core/util/Predicate<Ljava/lang/String;>;)Landroidx/core/content/IntentSanitizer$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowType(androidx.core.util.Predicate)>
pub fn[T : @AndroidxCoreUtil.IsPredicate] IntentSanitizer_Builder::allow_type(
  self : IntentSanitizer_Builder,
  filter : T,
) -> IntentSanitizer_Builder {
  let value = m_intent_sanitizer_builder__allow_type.invoke_obj_obj(
    self.0,
    filter.as_predicate().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__allow_type_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"allowType", b"(Ljava/lang/String;)Landroidx/core/content/IntentSanitizer$Builder;",
  false,
)

///|
/// Add a data type to the allowed type list.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#allowType(java.lang.String)>
pub fn IntentSanitizer_Builder::allow_type_string(
  self : IntentSanitizer_Builder,
  type_ : String,
) -> IntentSanitizer_Builder {
  let args = m_intent_sanitizer_builder__allow_type_string.borrow_args(1)
  args.set_string(0, type_)
  let value = m_intent_sanitizer_builder__allow_type_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_sanitizer_builder__allow_type_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"build", b"()Landroidx/core/content/IntentSanitizer;",
  false,
)

///|
/// Build the IntentSanitizer.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#build()>
pub fn IntentSanitizer_Builder::build(
  self : IntentSanitizer_Builder,
) -> IntentSanitizer {
  let value = m_intent_sanitizer_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntentSanitizer::from_jobject(obj)
  }
}

///|
let m_intent_sanitizer_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentSanitizer$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentSanitizer.Builder#Builder()>
pub fn IntentSanitizer_Builder::new() -> IntentSanitizer_Builder {
  let made = m_intent_sanitizer_builder__new.invoke_new_0()
  match made {
    Some(obj) => IntentSanitizer_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSanitizer_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSanitizer_Builder::cast(
  obj : T,
) -> IntentSanitizer_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
