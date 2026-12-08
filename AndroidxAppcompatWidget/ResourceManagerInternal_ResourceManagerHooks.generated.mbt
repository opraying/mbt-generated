///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal.ResourceManagerHooks>
/// java: androidx.appcompat.widget.ResourceManagerInternal$ResourceManagerHooks
pub struct ResourceManagerInternal_ResourceManagerHooks(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceManagerInternal_ResourceManagerHooks with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceManagerInternal_ResourceManagerHooks with fn from_jobject(
  obj,
) {
  ResourceManagerInternal_ResourceManagerHooks(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceManagerInternal_ResourceManagerHooks with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks",
  )
}

///|
pub impl Eq for ResourceManagerInternal_ResourceManagerHooks with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceManagerInternal_ResourceManagerHooks with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceManagerInternal_ResourceManagerHooks with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with Eq::{
  equal,
  not_equal,
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ResourceManagerInternal_ResourceManagerHooks with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceManagerInternal_ResourceManagerHooks",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsResourceManagerInternal_ResourceManagerHooks {
  fn as_resource_manager_internal_resource_manager_hooks(Self) -> ResourceManagerInternal_ResourceManagerHooks
}

///|
pub impl IsResourceManagerInternal_ResourceManagerHooks for ResourceManagerInternal_ResourceManagerHooks with fn as_resource_manager_internal_resource_manager_hooks(
  self,
) {
  self
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with IsResourceManagerInternal_ResourceManagerHooks::{
  as_resource_manager_internal_resource_manager_hooks,
}

///|
pub impl @JavaLang.IsObject for ResourceManagerInternal_ResourceManagerHooks with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceManagerInternal_ResourceManagerHooks with @JavaLang.IsObject::{
  as_object,
}

///|
let m_resource_manager_internal_resource_manager_hooks__create_drawable_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks", b"createDrawableFor",
  b"(Landroidx/appcompat/widget/ResourceManagerInternal;Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal.ResourceManagerHooks#createDrawableFor(androidx.appcompat.widget.ResourceManagerInternal,%20android.content.Context,%20int)>
pub fn[T0 : IsResourceManagerInternal, T1 : @AndroidContent.IsContext] ResourceManagerInternal_ResourceManagerHooks::create_drawable_for(
  self : ResourceManagerInternal_ResourceManagerHooks,
  resourceManager : T0,
  context : T1,
  resId : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_resource_manager_internal_resource_manager_hooks__create_drawable_for.borrow_args(
    3,
  )
  let held0 = resourceManager.as_resource_manager_internal().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, resId)
  let value = m_resource_manager_internal_resource_manager_hooks__create_drawable_for.invoke_obj(
    self.0,
    args,
  )
  m_resource_manager_internal_resource_manager_hooks__create_drawable_for.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_resource_manager_internal_resource_manager_hooks__get_tint_list_for_drawable_res : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks", b"getTintListForDrawableRes",
  b"(Landroid/content/Context;I)Landroid/content/res/ColorStateList;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal.ResourceManagerHooks#getTintListForDrawableRes(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ResourceManagerInternal_ResourceManagerHooks::get_tint_list_for_drawable_res(
  self : ResourceManagerInternal_ResourceManagerHooks,
  context : T,
  resId : Int32,
) -> @AndroidContentRes.ColorStateList? {
  let args = m_resource_manager_internal_resource_manager_hooks__get_tint_list_for_drawable_res.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resId)
  let value = m_resource_manager_internal_resource_manager_hooks__get_tint_list_for_drawable_res.invoke_obj(
    self.0,
    args,
  )
  m_resource_manager_internal_resource_manager_hooks__get_tint_list_for_drawable_res.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_resource_manager_internal_resource_manager_hooks__get_tint_mode_for_drawable_res : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks", b"getTintModeForDrawableRes",
  b"(I)Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal.ResourceManagerHooks#getTintModeForDrawableRes(int)>
pub fn ResourceManagerInternal_ResourceManagerHooks::get_tint_mode_for_drawable_res(
  self : ResourceManagerInternal_ResourceManagerHooks,
  resId : Int32,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_resource_manager_internal_resource_manager_hooks__get_tint_mode_for_drawable_res.invoke_obj_i32(
    self.0,
    resId,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_resource_manager_internal_resource_manager_hooks__tint_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks", b"tintDrawable",
  b"(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal.ResourceManagerHooks#tintDrawable(android.content.Context,%20int,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidGraphicsDrawable.IsDrawable] ResourceManagerInternal_ResourceManagerHooks::tint_drawable(
  self : ResourceManagerInternal_ResourceManagerHooks,
  context : T0,
  resId : Int32,
  drawable : T2,
) -> Bool {
  let args = m_resource_manager_internal_resource_manager_hooks__tint_drawable.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resId)
  let held2 = drawable.as_drawable().as_jobject()
  args.set_obj(2, held2)
  let value = m_resource_manager_internal_resource_manager_hooks__tint_drawable.invoke_bool(
    self.0,
    args,
  )
  m_resource_manager_internal_resource_manager_hooks__tint_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_resource_manager_internal_resource_manager_hooks__tint_drawable_using_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks", b"tintDrawableUsingColorFilter",
  b"(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal.ResourceManagerHooks#tintDrawableUsingColorFilter(android.content.Context,%20int,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidGraphicsDrawable.IsDrawable] ResourceManagerInternal_ResourceManagerHooks::tint_drawable_using_color_filter(
  self : ResourceManagerInternal_ResourceManagerHooks,
  context : T0,
  resId : Int32,
  drawable : T2,
) -> Bool {
  let args = m_resource_manager_internal_resource_manager_hooks__tint_drawable_using_color_filter.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resId)
  let held2 = drawable.as_drawable().as_jobject()
  args.set_obj(2, held2)
  let value = m_resource_manager_internal_resource_manager_hooks__tint_drawable_using_color_filter.invoke_bool(
    self.0,
    args,
  )
  m_resource_manager_internal_resource_manager_hooks__tint_drawable_using_color_filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceManagerInternal_ResourceManagerHooks::cast(
  obj : T,
) -> ResourceManagerInternal_ResourceManagerHooks? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ResourceManagerInternal$ResourceManagerHooks`.
pub fn ResourceManagerInternal_ResourceManagerHooks::implement(
  create_drawable_for? : (
    ResourceManagerInternal?,
    @AndroidContent.Context?,
    Int32,
  ) -> @AndroidGraphicsDrawable.Drawable? raise?,
  tint_drawable? : (
    @AndroidContent.Context?,
    Int32,
    @AndroidGraphicsDrawable.Drawable?,
  ) -> Bool raise?,
  get_tint_list_for_drawable_res? : (@AndroidContent.Context?, Int32) -> @AndroidContentRes.ColorStateList? raise?,
  tint_drawable_using_color_filter? : (
    @AndroidContent.Context?,
    Int32,
    @AndroidGraphicsDrawable.Drawable?,
  ) -> Bool raise?,
  get_tint_mode_for_drawable_res? : (Int32) -> @AndroidGraphics.PorterDuff_Mode? raise?,
) -> ResourceManagerInternal_ResourceManagerHooks raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks"],
    (__sig, __args) => {
      if __sig ==
        "createDrawableFor(Landroidx/appcompat/widget/ResourceManagerInternal;Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;" &&
        __args.length() >= 3 {
        match create_drawable_for {
          None => None
          Some(__cb) => {
            let __a0 : ResourceManagerInternal? = match __args[0] {
              None => None
              Some(obj) => Some(ResourceManagerInternal::from_jobject(obj))
            }
            let __a1 : @AndroidContent.Context? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            match __cb(__a0, __a1, __a2) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig ==
        "tintDrawable(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Z" &&
        __args.length() >= 3 {
        match tint_drawable {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidContent.Context? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 : @AndroidGraphicsDrawable.Drawable? = match __args[2] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "getTintListForDrawableRes(Landroid/content/Context;I)Landroid/content/res/ColorStateList;" &&
        __args.length() >= 2 {
        match get_tint_list_for_drawable_res {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidContent.Context? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            match __cb(__a0, __a1) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig ==
        "tintDrawableUsingColorFilter(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Z" &&
        __args.length() >= 3 {
        match tint_drawable_using_color_filter {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidContent.Context? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 : @AndroidGraphicsDrawable.Drawable? = match __args[2] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "getTintModeForDrawableRes(I)Landroid/graphics/PorterDuff$Mode;" &&
        __args.length() >= 1 {
        match get_tint_mode_for_drawable_res {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else {
        None
      }
    },
  )
  ResourceManagerInternal_ResourceManagerHooks::from_jobject(__proxy)
}
