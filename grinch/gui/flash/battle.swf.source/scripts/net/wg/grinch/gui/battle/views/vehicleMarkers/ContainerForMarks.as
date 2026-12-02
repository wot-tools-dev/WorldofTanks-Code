package net.wg.grinch.gui.battle.views.vehicleMarkers
{
   import flash.display.MovieClip;
   
   public class ContainerForMarks extends MovieClip
   {
      
      private static const CROSSHAIR:String = "crosshair";
      
      private static const DART_STUNNED:String = "dartStunned";
      
      private static const INVALID_INDEX:int = -1;
      
      private var states:Vector.<String> = new Vector.<String>();
      
      public function ContainerForMarks()
      {
         super();
         stop();
         visible = false;
      }
      
      public function showCrosshair(param1:Boolean) : void
      {
         this.updateState(param1,CROSSHAIR);
      }
      
      public function showDartStunned(param1:Boolean) : void
      {
         this.updateState(param1,DART_STUNNED);
      }
      
      private function updateState(param1:Boolean, param2:String) : void
      {
         var _loc3_:Number = Number(this.states.indexOf(param2));
         if(param1)
         {
            if(_loc3_ != INVALID_INDEX)
            {
               this.states.splice(_loc3_,1);
            }
            this.states.push(param2);
            gotoAndStop(param2);
            visible = true;
         }
         else
         {
            if(_loc3_ != INVALID_INDEX)
            {
               this.states.splice(_loc3_,1);
            }
            if(this.states.length == 0)
            {
               visible = false;
            }
            else
            {
               gotoAndStop(this.states[this.states.length - 1]);
            }
         }
      }
   }
}

