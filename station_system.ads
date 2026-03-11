package Station_System is
   -- Enable design by contract (assertions, pre/postconditions) globally
   pragma Assertion_Policy (Check);

   type Track_ID is range 1 .. 3;
   subtype Train_ID_Type is Integer range 1 .. 1000;

   -- A type to represent the status of tracks
   type Track_Occupied_Array is array (Track_ID) of Boolean;

   -- Protected object representing the access monitor to the station
   protected type Station_Monitor is
      -- Entry request
      -- Contract: We can only enter if the track was empty and the switch was free.
      -- The 'when' clause guarantees this at the start of execution.
      entry Request_Entry (Track_ID) (Train_Id : in Train_ID_Type);
      
      -- Clear the switch (allows trains to enter other free tracks)
      -- Precondition: Switch must currently be busy.
      -- Postcondition: Switch becomes free.
      procedure Clear_Switch (Train_Id : in Train_ID_Type);
      
      -- Clear the track itself after departure from the station
      -- Precondition: The track must currently be occupied.
      -- Postcondition: The track becomes free.
      procedure Leave_Track (Track : in Track_ID; Train_Id : in Train_ID_Type);

      -- Observer functions for contracts (must not modify state)
      function Is_Switch_Busy return Boolean;
      function Is_Track_Occupied (Track : in Track_ID) return Boolean;

   private
      Track_Occupied : Track_Occupied_Array := (others => False);
      Switch_Busy    : Boolean := False;
   end Station_Monitor;

   -- A shared global instance of the station
   Station : Station_Monitor;

end Station_System;
