/// Interface for receiving events about media routing changes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback>
/// java: android.media.MediaRouter$Callback
pub struct MediaRouter_Callback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaRouter_Callback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaRouter_Callback with from_jobject(obj) {
  MediaRouter_Callback(obj)
}

pub impl @JniRuntime.JavaObject for MediaRouter_Callback with static_class_name() {
  Some(b"android/media/MediaRouter$Callback")
}

pub impl Eq for MediaRouter_Callback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaRouter_Callback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaRouter_Callback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaRouter_Callback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaRouter_Callback with Eq::{equal, not_equal}

pub extend MediaRouter_Callback with Hash::{hash_combine, hash}

pub extend MediaRouter_Callback with Show::{output, to_string}

pub impl @debug.Debug for MediaRouter_Callback with to_repr(self) {
  @debug.Repr::opaque_("MediaRouter_Callback", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaRouter_Callback with @debug.Debug::{to_repr}

pub(open) trait IsMediaRouter_Callback {
  as_media_router_callback(Self) -> MediaRouter_Callback
}

pub impl IsMediaRouter_Callback for MediaRouter_Callback with as_media_router_callback(self) {
  self
}

pub extend MediaRouter_Callback with IsMediaRouter_Callback::{as_media_router_callback}

pub impl @JavaLang.IsObject for MediaRouter_Callback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaRouter_Callback with @JavaLang.IsObject::{as_object}

let m_media_router_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#Callback()>
pub fn MediaRouter_Callback::new() -> MediaRouter_Callback {
  let made = m_media_router_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaRouter_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRouter_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_media_router_callback__on_route_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteAdded", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when a route for the specified type was added.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteAdded(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_added(self : MediaRouter_Callback, router : T0, info : T1) -> Unit {
  let args = m_media_router_callback__on_route_added.borrow_args(2)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  m_media_router_callback__on_route_added.invoke_void(self.0, args)
  m_media_router_callback__on_route_added.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_router_callback__on_route_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteChanged", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when an aspect of the indicated route has changed.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteChanged(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_changed(self : MediaRouter_Callback, router : T0, info : T1) -> Unit {
  let args = m_media_router_callback__on_route_changed.borrow_args(2)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  m_media_router_callback__on_route_changed.invoke_void(self.0, args)
  m_media_router_callback__on_route_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_router_callback__on_route_grouped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteGrouped", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;Landroid/media/MediaRouter$RouteGroup;I)V", false)
/// Called when a route is added to a group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteGrouped(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo,%20android.media.MediaRouter.RouteGroup,%20int)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo, T2 : IsMediaRouter_RouteGroup] MediaRouter_Callback::on_route_grouped(self : MediaRouter_Callback, router : T0, info : T1, group : T2, index : Int) -> Unit {
  let args = m_media_router_callback__on_route_grouped.borrow_args(4)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = group.as_media_router_route_group().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, index)
  m_media_router_callback__on_route_grouped.invoke_void(self.0, args)
  m_media_router_callback__on_route_grouped.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_media_router_callback__on_route_presentation_display_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRoutePresentationDisplayChanged", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when a route's presentation display changes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRoutePresentationDisplayChanged(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_presentation_display_changed(self : MediaRouter_Callback, router : T0, info : T1) -> Unit {
  let args = m_media_router_callback__on_route_presentation_display_changed.borrow_args(2)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  m_media_router_callback__on_route_presentation_display_changed.invoke_void(self.0, args)
  m_media_router_callback__on_route_presentation_display_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_router_callback__on_route_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteRemoved", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when a route for the specified type was removed.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteRemoved(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_removed(self : MediaRouter_Callback, router : T0, info : T1) -> Unit {
  let args = m_media_router_callback__on_route_removed.borrow_args(2)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  m_media_router_callback__on_route_removed.invoke_void(self.0, args)
  m_media_router_callback__on_route_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_media_router_callback__on_route_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteSelected", b"(Landroid/media/MediaRouter;ILandroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when the supplied route becomes selected as the active route for the given route type.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteSelected(android.media.MediaRouter,%20int,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T2 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_selected(self : MediaRouter_Callback, router : T0, type_ : Int, info : T2) -> Unit {
  let args = m_media_router_callback__on_route_selected.borrow_args(3)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = info.as_media_router_route_info().as_jobject()
  args.set_obj(2, held2)
  m_media_router_callback__on_route_selected.invoke_void(self.0, args)
  m_media_router_callback__on_route_selected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

let m_media_router_callback__on_route_ungrouped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteUngrouped", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;Landroid/media/MediaRouter$RouteGroup;)V", false)
/// Called when a route is removed from a group.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteUngrouped(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo,%20android.media.MediaRouter.RouteGroup)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo, T2 : IsMediaRouter_RouteGroup] MediaRouter_Callback::on_route_ungrouped(self : MediaRouter_Callback, router : T0, info : T1, group : T2) -> Unit {
  let args = m_media_router_callback__on_route_ungrouped.borrow_args(3)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = group.as_media_router_route_group().as_jobject()
  args.set_obj(2, held2)
  m_media_router_callback__on_route_ungrouped.invoke_void(self.0, args)
  m_media_router_callback__on_route_ungrouped.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_media_router_callback__on_route_unselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteUnselected", b"(Landroid/media/MediaRouter;ILandroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when the supplied route becomes unselected as the active route for the given route type.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteUnselected(android.media.MediaRouter,%20int,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T2 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_unselected(self : MediaRouter_Callback, router : T0, type_ : Int, info : T2) -> Unit {
  let args = m_media_router_callback__on_route_unselected.borrow_args(3)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = info.as_media_router_route_info().as_jobject()
  args.set_obj(2, held2)
  m_media_router_callback__on_route_unselected.invoke_void(self.0, args)
  m_media_router_callback__on_route_unselected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

let m_media_router_callback__on_route_volume_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaRouter$Callback", b"onRouteVolumeChanged", b"(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V", false)
/// Called when a route's volume changes.
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter.Callback#onRouteVolumeChanged(android.media.MediaRouter,%20android.media.MediaRouter.RouteInfo)>
pub fn[T0 : IsMediaRouter, T1 : IsMediaRouter_RouteInfo] MediaRouter_Callback::on_route_volume_changed(self : MediaRouter_Callback, router : T0, info : T1) -> Unit {
  let args = m_media_router_callback__on_route_volume_changed.borrow_args(2)
  let held0 = router.as_media_router().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_media_router_route_info().as_jobject()
  args.set_obj(1, held1)
  m_media_router_callback__on_route_volume_changed.invoke_void(self.0, args)
  m_media_router_callback__on_route_volume_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] MediaRouter_Callback::cast(obj : T) -> MediaRouter_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

