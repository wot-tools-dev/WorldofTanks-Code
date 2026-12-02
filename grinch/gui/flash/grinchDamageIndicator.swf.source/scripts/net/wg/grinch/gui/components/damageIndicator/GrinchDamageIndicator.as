package net.wg.grinch.gui.components.damageIndicator
{
   import net.wg.data.constants.generated.DAMAGEINDICATOR;
   import net.wg.gui.components.damageIndicator.DamageIndicator;
   
   public class GrinchDamageIndicator extends DamageIndicator
   {
      
      private static const EXTENSION_NAME:String = "grinch";
      
      public function GrinchDamageIndicator()
      {
         super(EXTENSION_NAME);
      }
      
      override public function as_showExtended(param1:int, param2:String, param3:String, param4:int, param5:String, param6:String, param7:String, param8:Boolean, param9:uint) : void
      {
         if(param6 == DAMAGEINDICATOR.SPG)
         {
            param6 = DAMAGEINDICATOR.GRINCH_SPG;
         }
         else if(param6 == DAMAGEINDICATOR.AT_SPG)
         {
            param6 = DAMAGEINDICATOR.GRINCH_AT_SPG;
         }
         super.as_showExtended(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
   }
}

