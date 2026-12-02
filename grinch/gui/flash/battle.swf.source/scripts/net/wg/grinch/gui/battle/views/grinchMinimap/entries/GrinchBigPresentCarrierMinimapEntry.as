package net.wg.grinch.gui.battle.views.grinchMinimap.entries
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import net.wg.data.constants.Values;
   import net.wg.data.constants.generated.ATLAS_CONSTANTS;
   import net.wg.data.constants.generated.BATTLEATLAS;
   import net.wg.grinch.gui.battle.views.grinchMinimap.entries.generic.StaticMinimapEntry;
   
   public class GrinchBigPresentCarrierMinimapEntry extends StaticMinimapEntry
   {
      
      private static const RAYS_PLACEHOLDER:String = "raysPlaceholder";
      
      public var raysAnim:MovieClip = null;
      
      public function GrinchBigPresentCarrierMinimapEntry()
      {
         super();
      }
      
      override protected function configUI() : void
      {
         super.configUI();
         var _loc1_:Sprite = this.raysAnim.getChildByName(RAYS_PLACEHOLDER) as Sprite;
         if(_loc1_ != null)
         {
            App.atlasMgr.drawGraphics(ATLAS_CONSTANTS.BATTLE_ATLAS,BATTLEATLAS.BIG_PRESENT_CARRY,_loc1_.graphics,Values.EMPTY_STR,true,false,true);
         }
         play();
         this.raysAnim.play();
      }
      
      override protected function onDispose() : void
      {
         this.raysAnim = null;
         super.onDispose();
      }
   }
}

