package net.wg.grinch.gui.battle.views.vehicleMarkers
{
   import flash.display.GradientType;
   import flash.display.MovieClip;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import net.wg.gui.battle.views.vehicleMarkers.VMAtlasItemName;
   import net.wg.gui.battle.views.vehicleMarkers.VO.CrossOffset;
   import net.wg.gui.battle.views.vehicleMarkers.VehicleMarker;
   import scaleform.gfx.TextFieldEx;
   
   public class GrinchVehicleMarker extends VehicleMarker
   {
      
      private static const UNDERSCORE_STR:String = "_";
      
      private static const SUFFIX_DEAD:String = "dead";
      
      private static const MARKER_ALPHA_MAX:Number = 1;
      
      private static const MARKER_ALPHA_HALF:Number = 0.5;
      
      private static const GIFT_UI_IDX:int = 7;
      
      private static const MARKS_GIFT_OFFSET:int = 2;
      
      private static const MARKS_ACTION_OFFSET:int = 15;
      
      private static const MARKS_HOVER_OFFSET:int = -10;
      
      private static const SQUADMAN_BADGE_PREFIX:String = "squadmanBadge_";
      
      private static const SQUADMAN_BADGE_GAP:int = 3;
      
      private static const SCHEME_SQUADMAN:String = "vm_grinch_squadman";
      
      private static const SCHEME_SQUADMAN_DEAD:String = "vm_dead_grinch_squadman";
      
      private static const SCHEME_PLATOON_BG_DEAD:String = "vm_dead_grinch_platoon_bg";
      
      private static const PLATOON_BG_PADDING_X:int = 10;
      
      private static const PLATOON_BG_MIN_WIDTH:int = 60;
      
      private static const PLATOON_BG_HEIGHT:int = 40;
      
      private static const PLATOON_BG_GAP:int = 2;
      
      private static const PLATOON_BG_COLOR_CORE:uint = 6039812;
      
      private static const PLATOON_BG_COLOR_EDGE:uint = 9321731;
      
      private static const PLATOON_BG_ALPHA:Number = 0.5;
      
      private static const PLATOON_BG_CORE_STOP:int = 40;
      
      private static const GRADIENT_RATIO_MAX:int = 255;
      
      private static const PLATOON_INDICATOR_Y_OFFSET:int = -1;
      
      private static const NAME_OUTLINE_COLOR:uint = 0;
      
      private static const NAME_OUTLINE_BLUR:Number = 2;
      
      private static const NAME_OUTLINE_STRENGTH:Number = 1;
      
      public var giftCountUI:GrinchGiftUI = null;
      
      public var deployTimerField:TextField = null;
      
      public var containerForMarks:ContainerForMarks = null;
      
      public var squadmanBadge:MovieClip = null;
      
      public var platoonBackground:MovieClip = null;
      
      private var _type:String = "";
      
      private var _isSquadman:Boolean = false;
      
      private var _squadmanNumber:int = 0;
      
      private var _nameOutline:Array = null;
      
      public function GrinchVehicleMarker()
      {
         super();
         TextFieldEx.setNoTranslate(this.deployTimerField,true);
      }
      
      override protected function configUI() : void
      {
         super.configUI();
         this.deployTimerField.visible = false;
         this.squadmanBadge.visible = false;
         this.platoonBackground.visible = false;
         this._nameOutline = [new GlowFilter(NAME_OUTLINE_COLOR,1,NAME_OUTLINE_BLUR,NAME_OUTLINE_BLUR,NAME_OUTLINE_STRENGTH,BitmapFilterQuality.MEDIUM)];
      }
      
      override protected function layoutExtended(param1:int) : void
      {
         super.layoutExtended(param1);
         this.layoutSquadmanBadge();
         this.layoutPlatoonBackground();
      }
      
      private function updateSquadmanBadge() : void
      {
         if(this.squadmanBadge == null)
         {
            return;
         }
         this.squadmanBadge.graphics.clear();
         if(this._isSquadman && this._squadmanNumber > 0 && vmManager != null)
         {
            vmManager.drawWithCenterAlign(SQUADMAN_BADGE_PREFIX + this._squadmanNumber,this.squadmanBadge.graphics,false,false);
         }
         this.layoutSquadmanBadge();
         this.layoutPlatoonBackground();
      }
      
      private function layoutSquadmanBadge() : void
      {
         if(this.squadmanBadge == null || playerNameField == null)
         {
            return;
         }
         this.squadmanBadge.visible = this._isSquadman && this._squadmanNumber > 0 && playerNameField.visible;
         if(!this.squadmanBadge.visible)
         {
            return;
         }
         var _loc1_:Rectangle = playerNameField.getBounds(this);
         var _loc2_:Number = playerNameField.textWidth * playerNameField.scaleX * 0.5;
         this.squadmanBadge.x = _loc1_.left + _loc1_.width * 0.5 - _loc2_ - this.squadmanBadge.width - SQUADMAN_BADGE_GAP | 0;
         this.squadmanBadge.y = _loc1_.top + (_loc1_.height - this.squadmanBadge.height) * 0.5 + PLATOON_INDICATOR_Y_OFFSET | 0;
      }
      
      private function layoutPlatoonBackground() : void
      {
         if(this.platoonBackground == null || playerNameField == null || vmManager == null)
         {
            return;
         }
         this.platoonBackground.graphics.clear();
         this.platoonBackground.visible = this._isSquadman && playerNameField.visible;
         if(!this.platoonBackground.visible)
         {
            return;
         }
         var _loc1_:Rectangle = playerNameField.getBounds(this);
         var _loc2_:Number = playerNameField.textWidth * playerNameField.scaleX * 0.5;
         var _loc3_:Number = _loc1_.left + _loc1_.width * 0.5;
         var _loc4_:Number = _loc2_;
         if(this.squadmanBadge != null && this.squadmanBadge.visible)
         {
            _loc4_ = Math.max(_loc4_,_loc3_ - this.squadmanBadge.x);
         }
         var _loc5_:Number = Math.max(PLATOON_BG_MIN_WIDTH,_loc4_ * 2 + PLATOON_BG_PADDING_X * 2);
         var _loc6_:Number = _loc3_ - _loc5_ * 0.5;
         var _loc7_:Number = _loc1_.top + _loc1_.height * 0.5 + PLATOON_INDICATOR_Y_OFFSET;
         var _loc8_:Number = PLATOON_BG_HEIGHT * 0.5;
         if(healthBar != null && healthBar.visible)
         {
            _loc8_ = Math.min(_loc8_,healthBar.getBounds(this).top - PLATOON_BG_GAP - _loc7_);
         }
         if(_loc8_ <= 0)
         {
            this.platoonBackground.visible = false;
            return;
         }
         var _loc9_:Number = _loc7_ - _loc8_;
         var _loc10_:Number = _loc8_ * 2;
         var _loc11_:uint = PLATOON_BG_COLOR_CORE;
         var _loc12_:uint = PLATOON_BG_COLOR_EDGE;
         if(vehicleDestroyed)
         {
            _loc11_ = _loc12_ = vmManager.getRGB(SCHEME_PLATOON_BG_DEAD);
         }
         var _loc13_:Matrix = new Matrix();
         _loc13_.createGradientBox(_loc5_,_loc10_,0,_loc6_,_loc9_);
         this.platoonBackground.graphics.beginGradientFill(GradientType.RADIAL,[_loc11_,_loc11_,_loc12_],[PLATOON_BG_ALPHA,PLATOON_BG_ALPHA,0],[0,PLATOON_BG_CORE_STOP,GRADIENT_RATIO_MAX],_loc13_);
         this.platoonBackground.graphics.drawEllipse(_loc6_,_loc9_,_loc5_,_loc10_);
         this.platoonBackground.graphics.endFill();
      }
      
      override protected function updateMarkerColor() : void
      {
         super.updateMarkerColor();
         this.deployTimerField.textColor = vmManager.getRGB(markerSchemeName);
      }
      
      override protected function setMarkerState(param1:String) : void
      {
         super.setMarkerState(param1);
         this.updateNameColor();
         this.layoutPlatoonBackground();
      }
      
      private function updateNameColor() : void
      {
         if(vmManager == null)
         {
            return;
         }
         var _loc1_:String = markerSchemeName;
         if(this._isSquadman)
         {
            _loc1_ = vehicleDestroyed ? SCHEME_SQUADMAN_DEAD : SCHEME_SQUADMAN;
         }
         var _loc2_:uint = vmManager.getRGB(_loc1_);
         if(playerNameField != null)
         {
            playerNameField.textColor = _loc2_;
            playerNameField.filters = this._isSquadman ? this._nameOutline : null;
         }
         if(vehicleNameField != null)
         {
            vehicleNameField.textColor = _loc2_;
         }
      }
      
      override protected function getDamageColor(param1:uint) : String
      {
         var _loc2_:String = markerColor;
         if(_loc2_ == GrinchVehicleMarkersConstants.COLOR_CYAN || _loc2_ == GrinchVehicleMarkersConstants.COLOR_AMBER || _loc2_ == GrinchVehicleMarkersConstants.COLOR_MAGENTA || _loc2_ == GrinchVehicleMarkersConstants.COLOR_GREY)
         {
            return _loc2_;
         }
         return super.getDamageColor(param1);
      }
      
      override protected function prepareParts() : Array
      {
         var _loc1_:Array = super.prepareParts();
         _loc1_.splice(GIFT_UI_IDX,0,this.giftCountUI);
         _loc1_.push(this.containerForMarks);
         return _loc1_;
      }
      
      override protected function prepareOffsets() : Array
      {
         super.prepareOffsets();
         offsets.splice(GIFT_UI_IDX,0,0);
         offsets.push(0);
         return offsets;
      }
      
      override protected function prepareCrossOffsets() : Vector.<CrossOffset>
      {
         var _loc1_:Vector.<CrossOffset> = super.prepareCrossOffsets();
         _loc1_.splice(GIFT_UI_IDX,0,new CrossOffset());
         _loc1_.push(new CrossOffset(this.giftCountUI,MARKS_GIFT_OFFSET,actionMarker,MARKS_ACTION_OFFSET,vehicleMarkerHoverMC,MARKS_HOVER_OFFSET));
         return _loc1_;
      }
      
      override protected function updatePartsVisibility() : Vector.<Boolean>
      {
         var _loc1_:Vector.<Boolean> = super.updatePartsVisibility();
         _loc1_.splice(GIFT_UI_IDX,0,this.giftCountUI.visible);
         _loc1_.push(this.containerForMarks.visible);
         this.updateNameColor();
         return _loc1_;
      }
      
      override protected function onDispose() : void
      {
         if(this.giftCountUI != null)
         {
            this.giftCountUI.dispose();
            this.giftCountUI = null;
         }
         this.deployTimerField = null;
         this.containerForMarks = null;
         this.squadmanBadge = null;
         this.platoonBackground = null;
         this._nameOutline = null;
         super.onDispose();
      }
      
      override protected function setVehicleType() : void
      {
         var _loc1_:String = null;
         if(isObserver)
         {
            marker.vehicleTypeIcon.transform.colorTransform = vmManager.getTransform(markerSchemeName);
         }
         if(model == null)
         {
            return;
         }
         if(vehicleDestroyed)
         {
            _loc1_ = markerColor + UNDERSCORE_STR + model.vClass + UNDERSCORE_STR + SUFFIX_DEAD;
         }
         else if(model.speaking)
         {
            _loc1_ = VMAtlasItemName.SPEAKING_ICON;
         }
         else
         {
            _loc1_ = VMAtlasItemName.getVehicleTypeIconName(markerColor,model.vClass,model.hunt);
         }
         vmManager.drawWithCenterAlign(_loc1_,marker.vehicleTypeIcon.graphics,true,false,0,V_TYPE_ICON_Y);
      }
      
      override protected function isEnemy() : Boolean
      {
         return this._type == GrinchVehicleMarkersConstants.ENTITY_TYPE_ENEMY;
      }
      
      public function setEntityType(param1:String) : void
      {
         this._type = param1;
      }
      
      public function setSquadmanState(param1:Boolean, param2:int) : void
      {
         if(this._isSquadman == param1 && this._squadmanNumber == param2)
         {
            return;
         }
         this._isSquadman = param1;
         this._squadmanNumber = param2;
         this.updateNameColor();
         this.updateSquadmanBadge();
      }
      
      public function setGiftCount(param1:int, param2:int) : void
      {
         this.giftCountUI.visible = param1 > 0 || param2 > 0;
         if(this.giftCountUI.visible)
         {
            this.giftCountUI.setCount(param1,param2);
         }
         updateMarkerSettings();
      }
      
      public function showTurretDeploySeconds(param1:Number) : void
      {
         this.deployTimerField.visible = param1 > 0;
         marker.vehicleTypeIcon.alpha = this.deployTimerField.visible ? MARKER_ALPHA_HALF : MARKER_ALPHA_MAX;
         if(this.deployTimerField.visible)
         {
            this.deployTimerField.text = "-" + param1.toFixed(1) + "s";
         }
      }
      
      public function showDartStunnedMark(param1:Boolean) : void
      {
         this.containerForMarks.showDartStunned(param1);
         updateMarkerSettings();
      }
      
      public function showCrosshairMark(param1:Boolean) : void
      {
         this.containerForMarks.showCrosshair(param1);
         updateMarkerSettings();
      }
      
      public function updateRageUndeadHealth(param1:int) : void
      {
         setHealth(param1);
      }
   }
}

