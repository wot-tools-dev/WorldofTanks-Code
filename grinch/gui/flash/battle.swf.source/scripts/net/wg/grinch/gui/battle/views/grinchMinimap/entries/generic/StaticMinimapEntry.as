package net.wg.grinch.gui.battle.views.grinchMinimap.entries.generic
{
   import flash.display.Sprite;
   import net.wg.data.constants.Values;
   import net.wg.data.constants.generated.ATLAS_CONSTANTS;
   import net.wg.gui.battle.components.BattleUIComponent;
   import net.wg.infrastructure.managers.IAtlasManager;
   
   public class StaticMinimapEntry extends BattleUIComponent
   {
      
      public var atlasPlaceholder:Sprite = null;
      
      private var _atlasManager:IAtlasManager = App.atlasMgr;
      
      public function StaticMinimapEntry()
      {
         super();
      }
      
      public function as_setIcon(param1:String) : void
      {
         if(this.atlasPlaceholder == null)
         {
            return;
         }
         this._atlasManager.drawGraphics(ATLAS_CONSTANTS.BATTLE_ATLAS,param1,this.atlasPlaceholder.graphics,Values.EMPTY_STR,true);
      }
      
      override protected function configUI() : void
      {
         super.configUI();
      }
      
      override protected function onDispose() : void
      {
         this.atlasPlaceholder = null;
         this._atlasManager = null;
         super.onDispose();
      }
   }
}

