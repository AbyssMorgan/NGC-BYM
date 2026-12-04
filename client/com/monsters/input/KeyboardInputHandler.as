package com.monsters.input
{
   import com.cc.screenshot.screenshot;
   import flash.ui.Keyboard;
   import config.singletonlock.SingletonLock;
   import flash.events.KeyboardEvent;
   
   public class KeyboardInputHandler
   {
      
      protected static var s_Instance:KeyboardInputHandler = null;
      
      private static var keyunlock:int = 0;

       
      
      public function KeyboardInputHandler(param1:SingletonLock)
      {
         super();
      }
      
      protected static function get singletonLock() : SingletonLock
      {
         return new SingletonLock();
      }
      
      public static function get instance() : KeyboardInputHandler
      {
         s_Instance ||= new KeyboardInputHandler(singletonLock);
         return s_Instance;
      }
      
      public function OnKeyDown(param1:KeyboardEvent) : void
      {
         var bombId:String = null;
         switch(param1.keyCode)
         {
            case Keyboard.F3: bombId = "tw0"; break;
            case Keyboard.F2: bombId = "tw1"; break;
            case Keyboard.F1: bombId = "tw2"; break;

            case Keyboard.F8: bombId = "pb0"; break;
            case Keyboard.F7: bombId = "pb1"; break;
            case Keyboard.F6: bombId = "pb2"; break;
            case Keyboard.F5: bombId = "pb3"; break;

            case Keyboard.F12: bombId = "pu0"; break;
            case Keyboard.F11: bombId = "pu1"; break;
            case Keyboard.F10: bombId = "pu2"; break;
            case Keyboard.F9:  bombId = "pu3"; break;
         }
         if(bombId && !param1.shiftKey && !param1.ctrlKey && !param1.altKey && GLOBAL.isInAttackMode && UI2._top && UI2._top._catapult)
         {
            if(UI2._top._catapult.SelectBomb(bombId))
            {
               param1.stopImmediatePropagation();
			   param1.preventDefault();
            }
         }
         if(param1.shiftKey)
         {
            if(keyunlock == 0 && param1.keyCode == 38)
            {
               keyunlock = 1;
            }
            else if(keyunlock == 1 && param1.keyCode == 40)
            {
               keyunlock = 2;
            }
            else if(keyunlock == 2 && param1.keyCode == 37)
            {
               keyunlock = 3;
            }
            else if(keyunlock == 3 && param1.keyCode == 39)
            {
               screenshot.Show();
            }
            else
            {
               keyunlock = 0;
            }
         }
      }
   }
}
