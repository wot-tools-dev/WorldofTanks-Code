package net.wg.grinch.gui.battle.views.vehicleMarkers
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import net.wg.data.constants.InvalidationType;
   import net.wg.gui.battle.components.BattleUIComponent;
   
   public class GrinchGiftUI extends BattleUIComponent
   {
      
      public static const ANIM_TF_OFFSET:int = 2;
      
      public var giftCountTF:TextField = null;
      
      public var sunRaysAnim:SunRaysAnimation = null;
      
      public var bg:Sprite = null;
      
      private var isAnimationShown:Boolean = false;
      
      private var _realWidth:Number = 0;
      
      private var _realHeight:Number = 0;
      
      private var _originalTfX:int = 0;
      
      private var _originalBgX:int = 0;
      
      public function GrinchGiftUI()
      {
         super();
      }
      
      override protected function configUI() : void
      {
         super.configUI();
         this.calcRealSize();
         this._originalTfX = this.giftCountTF.x;
         this._originalBgX = this.bg.x;
      }
      
      override protected function draw() : void
      {
         super.draw();
         if(isInvalid(InvalidationType.DATA))
         {
            if(this.isAnimationShown)
            {
               this.sunRaysAnim.visible = true;
               this.sunRaysAnim.play();
               this.giftCountTF.x = this._originalTfX + ANIM_TF_OFFSET;
               this.bg.x = this._originalBgX + ANIM_TF_OFFSET;
            }
            else
            {
               this.sunRaysAnim.stop();
               this.sunRaysAnim.visible = false;
               this.giftCountTF.x = this._originalTfX;
               this.bg.x = this._originalBgX;
            }
         }
      }
      
      private function calcRealSize() : void
      {
         var _loc4_:DisplayObject = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc1_:Point = new Point();
         var _loc2_:Point = new Point();
         var _loc3_:int = 0;
         while(_loc3_ < numChildren)
         {
            _loc4_ = getChildAt(_loc3_);
            if(_loc4_ != this.sunRaysAnim)
            {
               if(_loc1_.x > _loc4_.x)
               {
                  _loc1_.x = _loc4_.x;
               }
               if(_loc1_.y > _loc4_.y)
               {
                  _loc1_.y = _loc4_.y;
               }
               _loc5_ = _loc4_.x + _loc4_.width;
               if(_loc2_.x < _loc5_)
               {
                  _loc2_.x = _loc5_;
               }
               _loc6_ = _loc4_.y + _loc4_.height;
               if(_loc2_.y < _loc6_)
               {
                  _loc2_.y = _loc6_;
               }
            }
            _loc3_++;
         }
         this._realWidth = _loc2_.x - _loc1_.x;
         this._realHeight = _loc2_.y - _loc1_.y;
      }
      
      public function setCount(param1:int, param2:int) : void
      {
         this.giftCountTF.text = (param1 + param2).toString();
         var _loc3_:* = param2 > 0;
         if(this.isAnimationShown != _loc3_)
         {
            this.isAnimationShown = _loc3_;
            invalidateData();
         }
      }
      
      override public function get width() : Number
      {
         return this._realWidth;
      }
      
      override public function get height() : Number
      {
         return this._realHeight;
      }
   }
}

