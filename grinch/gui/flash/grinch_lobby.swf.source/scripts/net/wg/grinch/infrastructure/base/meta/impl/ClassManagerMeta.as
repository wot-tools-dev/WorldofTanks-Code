package net.wg.grinch.infrastructure.base.meta.impl
{
   import net.wg.grinch.data.constants.generated.GRINCH_HANGAR_ALIASES;
   import net.wg.grinch.gui.lobby.hangar.eventEntryPoint.gfWrapper.GrinchEntryPoint;
   import net.wg.grinch.infrastructure.base.meta.IGrinchBannerEntryPointMeta;
   
   public class ClassManagerMeta
   {
      
      public static const NET_WG_GRINCH_DATA_CONSTANTS_GENERATED_GRINCH_HANGAR_ALIASES:Class = GRINCH_HANGAR_ALIASES;
      
      public static const NET_WG_GRINCH_GUI_LOBBY_HANGAR_EVENTENTRYPOINT_GFWRAPPER_GRINCHENTRYPOINT:Class = GrinchEntryPoint;
      
      public static const NET_WG_GRINCH_INFRASTRUCTURE_BASE_META_IGRINCHBANNERENTRYPOINTMETA:Class = IGrinchBannerEntryPointMeta;
      
      public static const NET_WG_GRINCH_INFRASTRUCTURE_BASE_META_IMPL_GRINCHBANNERENTRYPOINTMETA:Class = GrinchBannerEntryPointMeta;
      
      public function ClassManagerMeta()
      {
         super();
      }
   }
}

