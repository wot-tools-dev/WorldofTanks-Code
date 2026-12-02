package
{
   import net.wg.gui.battle.battleloading.SimpleBattleLoading;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol9")]
   public dynamic class SimpleBattleLoadingUI extends SimpleBattleLoading
   {
      
      public function SimpleBattleLoadingUI()
      {
         super();
         this.__setProp_form_SimpleBattleLoadingUI_form_0();
      }
      
      internal function __setProp_form_SimpleBattleLoadingUI_form_0() : *
      {
         try
         {
            form["componentInspectorSetting"] = true;
         }
         catch(e:Error)
         {
         }
         form.UIID = 58327041;
         form.enabled = true;
         form.enableInitCallback = false;
         form.visible = true;
         try
         {
            form["componentInspectorSetting"] = false;
         }
         catch(e:Error)
         {
         }
      }
   }
}

