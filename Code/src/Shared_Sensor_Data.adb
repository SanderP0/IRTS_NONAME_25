with Shared_Sensor_Data;

package body Shared_Sensor_Data is
   protected body Sensor_Data is
      -- Setters
      procedure Set_Distance_L (Value : Distance_cm) is
      begin
         Distance_L := Value;
      end Set_Distance_L;

      procedure Set_Distance_R (Value : Distance_cm) is
      begin
         Distance_R := Value;
      end Set_Distance_R;
      procedure Set_Distance_LL (Value : Distance_cm) is
      begin
         Distance_LL := Value;
      end Set_Distance_LL;

      procedure Set_Distance_RR (Value : Distance_cm) is
      begin
         Distance_RR := Value;
      end Set_Distance_RR;

      -- Getters
      function Get_Distance_L return Distance_cm is
      begin
         return Distance_L;
      end Get_Distance_L;

      function Get_Distance_R return Distance_cm is
      begin
         return Distance_R;
      end Get_Distance_R;

      function Get_Distance_RR return Distance_cm is
      begin
         return Distance_RR;
      end Get_Distance_RR;

      function Get_Distance_LL return Distance_cm is
      begin
         return Distance_LL;
      end Get_Distance_LL;

   end Sensor_Data;
end Shared_Sensor_Data;
