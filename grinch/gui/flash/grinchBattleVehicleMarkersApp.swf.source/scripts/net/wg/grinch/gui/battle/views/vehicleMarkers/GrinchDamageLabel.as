package net.wg.grinch.gui.battle.views.vehicleMarkers
{
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import net.wg.gui.battle.views.vehicleMarkers.DamageLabel;
   import scaleform.gfx.TextFieldEx;
   
   public class GrinchDamageLabel extends DamageLabel
   {
      
      public var cyan:TextField = null;
      
      public var amber:TextField = null;
      
      public var magenta:TextField = null;
      
      public var grey:TextField = null;
      
      public var grinchgold:TextField = null;
      
      public function GrinchDamageLabel()
      {
         super();
         this.cyan.visible = this.amber.visible = this.magenta.visible = this.grey.visible = this.grinchgold.visible = false;
         TextFieldEx.setNoTranslate(this.cyan,true);
         TextFieldEx.setNoTranslate(this.amber,true);
         TextFieldEx.setNoTranslate(this.magenta,true);
         TextFieldEx.setNoTranslate(this.grey,true);
         TextFieldEx.setNoTranslate(this.grinchgold,true);
         this.cyan.autoSize = TextFieldAutoSize.LEFT;
         this.amber.autoSize = TextFieldAutoSize.LEFT;
         this.magenta.autoSize = TextFieldAutoSize.LEFT;
         this.grey.autoSize = TextFieldAutoSize.LEFT;
         this.grinchgold.autoSize = TextFieldAutoSize.LEFT;
         updateTextFieldMap("cyan",this.cyan);
         updateTextFieldMap("amber",this.amber);
         updateTextFieldMap("magenta",this.magenta);
         updateTextFieldMap("grey",this.grey);
         updateTextFieldMap("grinchgold",this.grinchgold);
      }
      
      override public function set color(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         super.color = param1;
      }
      
      override public function dispose() : void
      {
         this.cyan = null;
         this.amber = null;
         this.magenta = null;
         this.grey = null;
         this.grinchgold = null;
         updateTextFieldMap("cyan",null);
         updateTextFieldMap("amber",null);
         updateTextFieldMap("magenta",null);
         updateTextFieldMap("grey",null);
         updateTextFieldMap("grinchgold",null);
         super.dispose();
      }
   }
}

