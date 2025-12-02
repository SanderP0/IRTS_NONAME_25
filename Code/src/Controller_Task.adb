with Shared_Control_Data;  use Shared_Control_Data;
with Shared_Sensor_Data;   use Shared_Sensor_Data;
with MicroBit.MotorDriver; use MicroBit.MotorDriver;
with MicroBit.Console;     use MicroBit.Console;
with HAL;                  use HAL;
with Ada.Exceptions;       use Ada.Exceptions;
with Ada.Real_Time;        use Ada.Real_Time;
with MicroBit.Types;       use MicroBit.Types;

package body Controller_Task is

   task body Controller is
      Period : constant Time_Span := Milliseconds (50);
      Next   : Time := Clock;

      Threshold     : constant Distance_cm := 20;
      SideThreshold : constant Distance_cm := 15;

      Dist_L, Dist_R   : Distance_cm := 0;
      Dist_LL, Dist_RR : Distance_cm := 0;

   begin
      loop
         Dist_L := Sensor_Data.Get_Distance_L;
         Dist_R := Sensor_Data.Get_Distance_R;
         Dist_LL := Sensor_Data.Get_Distance_LL;
         Dist_RR := Sensor_Data.Get_Distance_RR;

         if Dist_L < Threshold
           and Dist_R < Threshold
           and Dist_LL < Threshold
           and Dist_RR < Threshold
         then
            Control_Data.Set_State (Stop);

         elsif Dist_L < Threshold and then Dist_L < Dist_R then
            Control_Data.Set_State (Turn_Right);

         elsif Dist_R < Threshold and then Dist_R < Dist_L then
            Control_Data.Set_State (Turn_Left);

         elsif Dist_LL < SideThreshold and Dist_RR >= Dist_LL then
            Control_Data.Set_State (Strafe_Right);

         elsif Dist_RR < SideThreshold and Dist_LL >= Dist_RR then
            Control_Data.Set_State (Strafe_Left);

         else
            Control_Data.Set_State (Forward);
         end if;

         Next := Next + Period;
         delay until Next;
      end loop;

   exception
      when others =>
         Put_Line ("[CTRL] Exception");
   end Controller;

end Controller_Task;
