///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.Builder>
/// java: com.android.billingclient.api.InAppMessageParams$Builder
pub struct InAppMessageParams_Builder {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageParams_Builder with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageParams_Builder with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageParams_Builder with fn static_class_name() {
  Some(b"com/android/billingclient/api/InAppMessageParams$Builder")
}

///|
pub impl Eq for InAppMessageParams_Builder with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for InAppMessageParams_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for InAppMessageParams_Builder with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend InAppMessageParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend InAppMessageParams_Builder with Eq::{equal, not_equal}

///|
pub extend InAppMessageParams_Builder with Hash::{hash_combine, hash}

///|
pub extend InAppMessageParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for InAppMessageParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InAppMessageParams_Builder",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend InAppMessageParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsInAppMessageParams_Builder {
  fn as_in_app_message_params_builder(Self) -> InAppMessageParams_Builder
}

///|
pub impl IsInAppMessageParams_Builder for InAppMessageParams_Builder with fn as_in_app_message_params_builder(
  self,
) {
  self
}

///|
pub extend InAppMessageParams_Builder with IsInAppMessageParams_Builder::{
  as_in_app_message_params_builder,
}

///|
pub impl @JavaLang.IsObject for InAppMessageParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend InAppMessageParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_in_app_message_params_builder_add_all_in_app_message_categories_to_show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageParams$Builder", b"addAllInAppMessageCategoriesToShow",
  b"()Lcom/android/billingclient/api/InAppMessageParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.Builder#addAllInAppMessageCategoriesToShow()>
pub fn InAppMessageParams_Builder::add_all_in_app_message_categories_to_show(
  self : InAppMessageParams_Builder,
) -> InAppMessageParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_in_app_message_params_builder_add_all_in_app_message_categories_to_show.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InAppMessageParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InAppMessageParams_Builder::from_jobject(obj)
  }
}

///|
let m_in_app_message_params_builder_add_in_app_message_category_to_show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageParams$Builder", b"addInAppMessageCategoryToShow",
  b"(I)Lcom/android/billingclient/api/InAppMessageParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.Builder#addInAppMessageCategoryToShow(int)>
pub fn InAppMessageParams_Builder::add_in_app_message_category_to_show(
  self : InAppMessageParams_Builder,
  in_app_message_category_id : Int32,
) -> InAppMessageParams_Builder {
  let args = m_in_app_message_params_builder_add_in_app_message_category_to_show.borrow_args(
    1,
  )
  args.set_i32(0, in_app_message_category_id)
  let value = m_in_app_message_params_builder_add_in_app_message_category_to_show.invoke_obj(
    self.obj,
    args,
  )
  m_in_app_message_params_builder_add_in_app_message_category_to_show.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InAppMessageParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InAppMessageParams_Builder::from_jobject(obj)
  }
}

///|
let m_in_app_message_params_builder_build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageParams$Builder", b"build", b"()Lcom/android/billingclient/api/InAppMessageParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.Builder#build()>
pub fn InAppMessageParams_Builder::build(
  self : InAppMessageParams_Builder,
) -> InAppMessageParams {
  let args = @JniRuntime.Args::make(0)
  let value = m_in_app_message_params_builder_build.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      InAppMessageParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InAppMessageParams::from_jobject(obj)
  }
}

///|
let m_in_app_message_params_builder_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageParams$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.Builder#Builder()>
pub fn InAppMessageParams_Builder::new() -> InAppMessageParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let made = m_in_app_message_params_builder_new.invoke_new(args)
  match made {
    Some(obj) => InAppMessageParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InAppMessageParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InAppMessageParams_Builder::cast(
  obj : T,
) -> InAppMessageParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
