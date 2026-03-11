with Ada.Text_IO; use Ada.Text_IO;

package body Station_System is

   protected body Station_Monitor is

      -- Pure state getter methods for the contracts
      function Is_Switch_Busy return Boolean is
      begin
         return Switch_Busy;
      end Is_Switch_Busy;

      function Is_Track_Occupied (Track : in Track_ID) return Boolean is
      begin
         return Track_Occupied (Track);
      end Is_Track_Occupied;

      -- Entry implementation
      entry Request_Entry (for Track in Track_ID) (Train_Id : in Train_ID_Type)
        when not Track_Occupied (Track) and not Switch_Busy is
      begin
         Switch_Busy := True;
         Track_Occupied (Track) := True;
         Put_Line ("--> SWITCH: Setting to track" & Track_ID'Image (Track) & " for train" & Train_ID_Type'Image (Train_Id));
      end Request_Entry;

      procedure Clear_Switch (Train_Id : in Train_ID_Type) is
      begin
         pragma Assert (Switch_Busy, "Precondition failed: Switch must be busy to clear it.");
         Switch_Busy := False;
         Put_Line ("<-- SWITCH: Train" & Train_ID_Type'Image (Train_Id) & " fully passed the switch.");
         pragma Assert (not Switch_Busy, "Postcondition failed: Switch is not free.");
      end Clear_Switch;

      procedure Leave_Track (Track : in Track_ID; Train_Id : in Train_ID_Type) is
      begin
         pragma Assert (Track_Occupied (Track), "Precondition failed: Track must be occupied to leave it.");
         Track_Occupied (Track) := False;
         Put_Line ("<<< DEPARTURE: Train" & Train_ID_Type'Image (Train_Id) & " left the station. Track" & Track_ID'Image (Track) & " is free.");
         pragma Assert (not Track_Occupied (Track), "Postcondition failed: Track is not free.");
      end Leave_Track;

   end Station_Monitor;

end Station_System;
