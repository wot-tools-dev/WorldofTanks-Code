package
{
   import net.wg.gui.battle.battleloading.SimpleBattleLoadingForm;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol8")]
   public dynamic class simpleBattleLoadingForm extends SimpleBattleLoadingForm
   {
      
      public function simpleBattleLoadingForm()
      {
         super();
         this.__setProp_loadingBar_BattleLoadingFormUI_loadingBar_0();
      }
      
      internal function __setProp_loadingBar_BattleLoadingFormUI_loadingBar_0() : *
      {
         try
         {
            loadingBar["componentInspectorSetting"] = true;
         }
         catch(e:Error)
         {
         }
         loadingBar.UIID = 58327040;
         loadingBar.enabled = true;
         loadingBar.enableInitCallback = false;
         loadingBar.maximum = 1;
         loadingBar.minimum = 0;
         loadingBar.value = 0;
         loadingBar.visible = true;
         try
         {
            loadingBar["componentInspectorSetting"] = false;
         }
         catch(e:Error)
         {
         }
      }
   }
}

