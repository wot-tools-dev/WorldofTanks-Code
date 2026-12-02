package net.wg.grinch.app.impl
{
   import net.wg.app.iml.base.BaseRootApp;
   import net.wg.grinch.infrastructure.base.meta.impl.ClassManagerExtensionBattleDamageIndicatorMeta;
   import net.wg.infrastructure.base.meta.impl.ClassManagerBattleDamageIndicatorMeta;
   import net.wg.infrastructure.interfaces.IRootAppMainContent;
   
   public class GrinchBattleDamageIndicatorApp extends BaseRootApp
   {
      
      public static const CLASS_MANAGER_META:Class = ClassManagerBattleDamageIndicatorMeta;
      
      public static const EXT_CLASS_MANAGER_META:Class = ClassManagerExtensionBattleDamageIndicatorMeta;
      
      public function GrinchBattleDamageIndicatorApp()
      {
         super(new GrinchDamageIndicatorUI());
      }
      
      public function get dmgIndicator() : IRootAppMainContent
      {
         return main;
      }
   }
}

