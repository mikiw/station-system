with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Float_Random;
with Station_System; use Station_System; -- Import our new DbC package

procedure Station_Controller is

   -- Random number generator to simulate arrival delays
   Gen : Ada.Numerics.Float_Random.Generator;

   -- Task represents a separate concurrent process (a single, physical train in the system)
   task type Train_Task is
      entry Start (Id : Train_ID_Type; Track : Track_ID);
   end Train_Task;

   task body Train_Task is
      My_Id      : Train_ID_Type;
      My_Track   : Track_ID;
      Delay_Secs : Duration;
   begin
      accept Start (Id : Train_ID_Type; Track : Track_ID) do
         My_Id := Id;
         My_Track := Track;
      end Start;

      -- Trains arrive randomly in a time interval (1.0 .. 5.0 seconds)
      Delay_Secs := Duration (Ada.Numerics.Float_Random.Random (Gen) * 4.0 + 1.0);
      delay Delay_Secs;

      Put_Line ("[!] Train" & Train_ID_Type'Image(My_Id) & " is approaching, requesting track" & Track_ID'Image(My_Track));
      
      -- Asynchronous wait with a time limit (timeout):
      select
         -- Train requests and blocks until its track AND the switch are available
         Station.Request_Entry (My_Track) (My_Id);
         
         -- Passing through the switch (takes 1.5 seconds)
         delay 1.5; 
         Station.Clear_Switch (My_Id); -- Freeing the switch for approaching trains!
         
         -- Train stopping at the platform (passenger exchange, 3 seconds)
         Put_Line ("... STOPPING: Train" & Train_ID_Type'Image(My_Id) & " is exchanging passengers on track" & Track_ID'Image(My_Track));
         delay 3.0; 
         
         -- End of stop, departure to the next destination
         Station.Leave_Track (My_Track, My_Id);
      or
         -- Hard Real-Time limits: if the train waits at the semaphore for more than 4 seconds, trigger emergency braking.
         delay 4.0;
         Put_Line ("!!! ALARM: Train" & Train_ID_Type'Image(My_Id) & " - EMERGENCY BRAKING! No safe path in allowed maximum time!");
      end select;
   end Train_Task;

   -- We create an array of 6 train tasks that will try to get to our 3 tracks
   Trains : array (1 .. 6) of Train_Task;
   Destinations : constant array (1 .. 6) of Track_ID := (1, 2, 1, 3, 2, 3);
   
begin
   Ada.Numerics.Float_Random.Reset (Gen);
   Put_Line ("============================================================");
   Put_Line ("      RAILWAY SWITCH MANAGEMENT SYSTEM - REAL TIME          ");
   Put_Line ("============================================================");
   
   for I in Trains'Range loop
      Trains(I).Start (Train_ID_Type(I), Destinations(I));
   end loop;
   
   -- The main task blocks until all child tasks (trains) finish their execution
end Station_Controller;
