package net.wg.grinch.gui.battle.views.grinchMinimap
{
   import flash.geom.Rectangle;
   import net.wg.data.constants.generated.BATTLEATLAS;
   import net.wg.gui.battle.views.minimap.Minimap;
   
   public class GrinchMinimap extends Minimap
   {
      
      public function GrinchMinimap()
      {
         super();
      }
      
      override protected function setForeground() : void
      {
         foreground0.imageName = BATTLEATLAS.GRINCH_MINIMAP_B1;
         foreground1.imageName = BATTLEATLAS.GRINCH_MINIMAP_B2;
         foreground2.imageName = BATTLEATLAS.GRINCH_MINIMAP_B3;
         foreground3.imageName = BATTLEATLAS.GRINCH_MINIMAP_B4;
         foreground4.imageName = BATTLEATLAS.GRINCH_MINIMAP_B5;
         foreground5.imageName = BATTLEATLAS.GRINCH_MINIMAP_B6;
      }
      
      override public function getRectangles() : Vector.<Rectangle>
      {
         if(!visible)
         {
            return null;
         }
         return new <Rectangle>[mapHit.getBounds(App.stage)];
      }
   }
}

