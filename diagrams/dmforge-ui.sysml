package DnDMasterAssistant {
    private import ScalarValues::*;

    package DnDMasterUI {
        part def EncounterTracker {
            attribute currentRound : Integer;
            attribute activeTurnIndex : Integer;
            attribute combatantCount : Integer;
        }

        part def EncounterDirector {
            attribute tensionScorePercent : Integer;
            attribute partyActualDPR : Real;
            attribute estimatedRoundsLeft : Integer;
            attribute activeTriggerAlert : String;
        }

        part def BestiaryPanel {
            attribute selectedCreatureName : String;
            attribute armorClass : Integer;
            attribute maxHitPoints : Integer;
        }

        part def DiceRollerWidget {
            attribute diceSides : Integer;
            attribute modifier : Integer;
            attribute lastRollResult : Integer;
        }

        part def MasterNotesPanel {
            attribute campaignTitle : String;
            attribute sceneTitle : String;
            attribute isPrivateToDM : Boolean = true;
        }

        part def MainWindow {
            attribute windowTitle : String = "DM Forge — Помощник Мастера D&D 5e";
            attribute darkThemeEnabled : Boolean = true;

            part encounterTracker : EncounterTracker;
            part encounterDirector : EncounterDirector;
            part bestiaryPanel : BestiaryPanel;
            part diceRoller : DiceRollerWidget;
            part masterNotes : MasterNotesPanel;
        }
    }
}
