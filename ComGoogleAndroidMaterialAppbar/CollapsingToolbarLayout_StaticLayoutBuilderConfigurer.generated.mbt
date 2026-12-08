///|
/// Interface that allows for further customization of the provided android.text.StaticLayout}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.StaticLayoutBuilderConfigurer>
/// java: com.google.android.material.appbar.CollapsingToolbarLayout$StaticLayoutBuilderConfigurer
pub struct CollapsingToolbarLayout_StaticLayoutBuilderConfigurer(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn from_jobject(
  obj,
) {
  CollapsingToolbarLayout_StaticLayoutBuilderConfigurer(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer",
  )
}

///|
pub impl Eq for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with Eq::{
  equal,
  not_equal,
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CollapsingToolbarLayout_StaticLayoutBuilderConfigurer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCollapsingToolbarLayout_StaticLayoutBuilderConfigurer {
  fn as_collapsing_toolbar_layout_static_layout_builder_configurer(Self) -> CollapsingToolbarLayout_StaticLayoutBuilderConfigurer
}

///|
pub impl IsCollapsingToolbarLayout_StaticLayoutBuilderConfigurer for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn as_collapsing_toolbar_layout_static_layout_builder_configurer(
  self,
) {
  self
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with IsCollapsingToolbarLayout_StaticLayoutBuilderConfigurer::{
  as_collapsing_toolbar_layout_static_layout_builder_configurer,
}

///|
pub impl @ComGoogleAndroidMaterialInternal.IsStaticLayoutBuilderConfigurer for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn as_static_layout_builder_configurer(
  self,
) {
  @ComGoogleAndroidMaterialInternal.StaticLayoutBuilderConfigurer::from_jobject(
    self.0,
  )
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with @ComGoogleAndroidMaterialInternal.IsStaticLayoutBuilderConfigurer::{
  as_static_layout_builder_configurer,
}

///|
pub impl @JavaLang.IsObject for CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_StaticLayoutBuilderConfigurer with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] CollapsingToolbarLayout_StaticLayoutBuilderConfigurer::cast(
  obj : T,
) -> CollapsingToolbarLayout_StaticLayoutBuilderConfigurer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.appbar.CollapsingToolbarLayout$StaticLayoutBuilderConfigurer.configure`.
pub fn CollapsingToolbarLayout_StaticLayoutBuilderConfigurer::implement(
  configure : (@AndroidText.StaticLayout_Builder) -> Unit raise?,
) -> CollapsingToolbarLayout_StaticLayoutBuilderConfigurer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer",
    ],
    (__sig, __args) => {
      if __sig == "configure(Landroid/text/StaticLayout$Builder;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidText.StaticLayout_Builder = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidText.StaticLayout_Builder::from_jobject(
              @JniRuntime.null_object(),
            )
          }
          Some(obj) => @AndroidText.StaticLayout_Builder::from_jobject(obj)
        }
        configure(__a0)
        None
      } else {
        None
      }
    },
  )
  CollapsingToolbarLayout_StaticLayoutBuilderConfigurer::from_jobject(__proxy)
}
