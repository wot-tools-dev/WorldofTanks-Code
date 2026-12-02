package net.wg.grinch.gui.battle.views.grinchMinimap.entries
{
   import net.wg.gui.battle.components.BaseProgressCircle;
   import net.wg.gui.battle.components.HpProgressCircle;
   import net.wg.gui.battle.views.minimap.components.entries.vehicle.VehicleMinimapEntry;
   
   public class GrinchVehicleMinimapEntry extends VehicleMinimapEntry
   {
      
      public function GrinchVehicleMinimapEntry()
      {
         super();
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.TEAM_1_CYAN] = enemyRedAnimation;
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.TEAM_2_AMBER] = enemyRedAnimation;
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.TEAM_3_MAGENTA] = enemyRedAnimation;
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.TEAM_4_GREY] = enemyRedAnimation;
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.PLATOON_1_CYAN] = enemyRedAnimation;
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.PLATOON_2_AMBER] = enemyRedAnimation;
         _vehicleAnimations[GrinchVehicleMinimapEntryConst.PLATOON_3_MAGENTA] = enemyRedAnimation;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_TEAM_1] = BaseProgressCircle.ENEMY_STATE;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_TEAM_2] = BaseProgressCircle.ENEMY_STATE;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_TEAM_3] = BaseProgressCircle.ENEMY_STATE;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_TEAM_4] = BaseProgressCircle.ENEMY_STATE;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_GRINCH_PLATOON_1] = HpProgressCircle.PLATOON_STATE;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_GRINCH_PLATOON_2] = HpProgressCircle.PLATOON_STATE;
         _hpTypeMap[GrinchVehicleMinimapEntryConst.LABEL_GRINCH_PLATOON_3] = HpProgressCircle.PLATOON_STATE;
      }
   }
}

