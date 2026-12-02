package net.wg.grinch.gui.battle.views.vehicleMarkers
{
   import net.wg.gui.battle.views.vehicleMarkers.HealthBar;
   
   public class GrinchHealthBar extends HealthBar
   {
      
      public function GrinchHealthBar()
      {
         super();
      }
      
      override protected function getBarColor() : String
      {
         var _loc1_:String = color;
         if(_loc1_ == GrinchVehicleMarkersConstants.COLOR_CYAN || _loc1_ == GrinchVehicleMarkersConstants.COLOR_AMBER || _loc1_ == GrinchVehicleMarkersConstants.COLOR_MAGENTA || _loc1_ == GrinchVehicleMarkersConstants.COLOR_GREY)
         {
            return _loc1_;
         }
         return super.getBarColor();
      }
   }
}

