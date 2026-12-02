package net.wg.grinch.gui.battle
{
   import flash.events.Event;
   import net.wg.data.constants.generated.BATTLE_VIEW_ALIASES;
   import net.wg.grinch.gui.battle.views.grinchHud.GrinchHud;
   import net.wg.gui.battle.components.TimersPanel;
   import net.wg.gui.battle.views.BaseBattlePage;
   import net.wg.gui.battle.views.battleMessenger.BattleMessenger;
   import net.wg.gui.battle.views.battleNotifier.BattleNotifier;
   import net.wg.gui.battle.views.debugPanel.DebugPanel;
   import net.wg.gui.components.hintPanel.HintPanel;
   import net.wg.infrastructure.events.FocusRequestEvent;
   import net.wg.infrastructure.interfaces.IDAAPIModule;
   
   public class GrinchBattlePage extends BaseBattlePage
   {
      
      private static const HINT_PANEL_Y_SHIFT_MULTIPLIER:Number = 1.7;
      
      private static const HINT_PANEL_X_OFFSET:Number = 350;
      
      public var battleNotifier:BattleNotifier = null;
      
      public var debugPanel:DebugPanel = null;
      
      public var destroyTimersPanel:TimersPanel = null;
      
      public var grinchHud:GrinchHud = null;
      
      public var hintPanel:HintPanel = null;
      
      public var battleMessenger:BattleMessenger = null;
      
      public function GrinchBattlePage()
      {
         super();
      }
      
      override public function updateStage(param1:Number, param2:Number) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         super.updateStage(param1,param2);
         var _loc3_:uint = uint(param1 >> 1);
         var _loc4_:uint = uint(param2 >> 1);
         if(this.destroyTimersPanel)
         {
            this.destroyTimersPanel.updateStage(param1,param2);
         }
         if(this.battleNotifier)
         {
            this.battleNotifier.updateStage(param1,param2);
         }
         if(Boolean(ribbonsPanel) && param2 <= 900)
         {
            _loc5_ = 190;
            _loc6_ = _loc4_ - _loc5_ - 84;
            ribbonsPanel.setFreeWorkingHeight(_loc6_);
            _loc7_ = _loc4_ + (_loc6_ - ribbonsPanel.freeHeightForRenderers >> 1) + _loc5_;
            ribbonsPanel.y = _loc7_;
         }
         this.battleMessenger.y = _loc4_;
         this.grinchHud.updateStage(param1,param2);
         this.updateHintPanelPosition();
      }
      
      protected function updateHintPanelPosition() : void
      {
         this.hintPanel.x = _originalWidth - HINT_PANEL_X_OFFSET - this.hintPanel.width >> 1;
         this.hintPanel.y = HINT_PANEL_Y_SHIFT_MULTIPLIER * (_originalHeight - this.hintPanel.height >> 1) ^ 0;
      }
      
      override protected function initializeMessageLists() : void
      {
      }
      
      override protected function registerComponent(param1:IDAAPIModule, param2:String) : void
      {
         if(param1)
         {
            super.registerComponent(param1,param2);
         }
      }
      
      override protected function vehicleErrorMessageListPositionUpdate() : void
      {
      }
      
      override protected function vehicleMessageListPositionUpdate() : void
      {
      }
      
      override protected function playerMessageListPositionUpdate() : void
      {
      }
      
      override protected function configUI() : void
      {
         if(postmortemPanelUI)
         {
            postmortemPanelUI.isEnabledPostmortemPanel = false;
         }
         this.battleMessenger.addEventListener(FocusRequestEvent.REQUEST_FOCUS,this.onBattleMessengerRequestFocusHandler);
         this.battleMessenger.addEventListener(BattleMessenger.REMOVE_FOCUS,this.onBattleMessengerRemoveFocusHandler);
         super.configUI();
      }
      
      override protected function onPopulate() : void
      {
         this.registerComponent(this.debugPanel,BATTLE_VIEW_ALIASES.DEBUG_PANEL);
         if(this.destroyTimersPanel)
         {
            this.registerComponent(this.destroyTimersPanel,BATTLE_VIEW_ALIASES.TIMERS_PANEL);
         }
         if(this.battleNotifier)
         {
            this.registerComponent(this.battleNotifier,BATTLE_VIEW_ALIASES.BATTLE_NOTIFIER);
         }
         this.registerComponent(this.grinchHud,BATTLE_VIEW_ALIASES.GRINCH_HUD);
         this.registerComponent(this.hintPanel,BATTLE_VIEW_ALIASES.HINT_PANEL);
         this.registerComponent(this.battleMessenger,BATTLE_VIEW_ALIASES.BATTLE_MESSENGER);
         super.onPopulate();
      }
      
      override protected function onBeforeDispose() : void
      {
         this.battleMessenger.removeEventListener(FocusRequestEvent.REQUEST_FOCUS,this.onBattleMessengerRequestFocusHandler);
         this.battleMessenger.removeEventListener(BattleMessenger.REMOVE_FOCUS,this.onBattleMessengerRemoveFocusHandler);
         this.battleMessenger = null;
         super.onBeforeDispose();
      }
      
      override protected function onDispose() : void
      {
         this.debugPanel = null;
         this.destroyTimersPanel = null;
         this.battleNotifier = null;
         this.grinchHud = null;
         this.hintPanel = null;
         super.onDispose();
      }
      
      private function onBattleMessengerRequestFocusHandler(param1:FocusRequestEvent) : void
      {
         setFocus(param1.focusContainer.getComponentForFocus());
      }
      
      private function onBattleMessengerRemoveFocusHandler(param1:Event) : void
      {
         setFocus(this);
      }
   }
}

