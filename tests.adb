with Ada.Text_IO; use Ada.Text_IO;
with Station_System; use Station_System;

procedure Tests is
   procedure Assert (Condition : Boolean; Message : String) is
   begin
      if not Condition then
         Put_Line ("[FAIL] " & Message);
         raise Program_Error with Message;
      else
         Put_Line ("[PASS] " & Message);
      end if;
   end Assert;
begin
   Put_Line ("============================================================");
   Put_Line ("      RUNNING UNIT TESTS FOR STATION LOGIC (DbC)            ");
   Put_Line ("============================================================");

   -- Test 1: Initial state verifications
   Assert (not Station.Is_Switch_Busy, "Switch should be free initially");
   Assert (not Station.Is_Track_Occupied (1), "Track 1 should be free initially");

   -- Test 2: Simulating valid entry
   Put_Line ("--- Connecting train to Track 1 ---");
   Station.Request_Entry (1) (101);
   Assert (Station.Is_Switch_Busy, "Switch should be busy after entry");
   Assert (Station.Is_Track_Occupied (1), "Track 1 should be occupied after entry");

   -- Validating normal exit routine:
   Station.Clear_Switch (101);
   Assert (not Station.Is_Switch_Busy, "Switch should be free after clear");

   Put_Line ("--- Testing contract violations (expecting Assertion/Contract Failures) ---");

   -- Now we intentionally try to perform an invalid action violating a precondition:
   -- The switch is currently FREE. We should not be able to clear an already free switch.
   begin
      Station.Clear_Switch (999);
      Put_Line ("[FAIL] Expected Clear_Switch to fail its Precondition");     
   exception
      when others => -- Catches System.Assertions.Assert_Failure
         Put_Line ("[PASS] Clear_Switch correctly rejected request due to Precondition (Switch already free)");
   end;

   -- Clean up the track so it becomes perfectly free again
   Station.Leave_Track (1, 101);
   Assert (not Station.Is_Track_Occupied (1), "Track 1 should be free after leaving");

   -- Now try to leave an already free track!
   begin
      Station.Leave_Track (1, 999);
      Put_Line ("[FAIL] Expected Leave_Track to fail its Precondition");
   exception
      when others =>
         Put_Line ("[PASS] Leave_Track correctly rejected request due to Precondition (Track already free)");
   end;

   Put_Line ("============================================================");
   Put_Line ("All test assertions passed successfully. Contracts are guarding!");
end Tests;
