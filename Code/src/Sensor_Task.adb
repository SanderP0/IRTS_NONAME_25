with Shared_Sensor_Data;   use Shared_Sensor_Data;
with MicroBit.MotorDriver; use MicroBit.MotorDriver;
with MicroBit.Console;     use MicroBit.Console;
with MicroBit;             use MicroBit;
with MicroBit.Ultrasonic;
with MicroBit.Types;       use MicroBit.Types;
with Ada.Real_Time;        use Ada.Real_Time;
with Ada.Exceptions;       use Ada.Exceptions;

package body Sensor_Task is
   task body Sensor is
      Period        : constant Time_Span := Milliseconds (50);
      Next          : Time := Clock;
      Start, Finish : Time;

      package SensorL is new
        MicroBit.Ultrasonic (MB_P15, MB_P12); -- P8 er fucked
      package SensorR is new MicroBit.Ultrasonic (MB_P14, MB_P0);
      package SensorRR is new
        MicroBit.Ultrasonic (MB_P1, MB_P2);  -- (Trig, Echo)
      package SensorLL is new MicroBit.Ultrasonic (MB_P16, MB_P13);

      Distance_L, Distance_R, Distance_LL, Distance_RR : Distance_cm := 0;
   begin
      loop
         Start := Clock;

         Distance_L := SensorL.Read;
         Distance_R := SensorR.Read;
         Distance_LL := SensorLL.Read;
         Distance_RR := SensorRR.Read;

         Sensor_Data.Set_Distance_L (Distance_L);
         Sensor_Data.Set_Distance_R (Distance_R);
         Sensor_Data.Set_Distance_LL (Distance_LL);
         Sensor_Data.Set_Distance_RR (Distance_RR);

         Next := Next + Period;
         delay until Next;
      end loop;
   exception
      when others =>
         Put_Line ("[SENSOR] Exception!");

   end Sensor;
end Sensor_Task;
