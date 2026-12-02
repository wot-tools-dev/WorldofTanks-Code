package net.wg.grinch.gui.battle.views.damageIndicator
{
   import net.wg.data.constants.generated.DAMAGEINDICATOR;
   import net.wg.gui.components.damageIndicator.ExtendedStateContainer;
   
   public class GrinchExtendedStateContainer extends ExtendedStateContainer
   {
      
      private static const GRINCH_TANK_TYPE_ICONS:Vector.<String> = new <String>[DAMAGEINDICATOR.GRINCH_SPG,DAMAGEINDICATOR.GRINCH_AT_SPG];
      
      public function GrinchExtendedStateContainer()
      {
         super();
      }
      
      override protected function getTankTypeIconsVector() : Vector.<String>
      {
         var _loc1_:Vector.<String> = super.getTankTypeIconsVector();
         return _loc1_.concat(GRINCH_TANK_TYPE_ICONS);
      }
   }
}

