////////////////////////////////////////////////////////////////////////////////
/*  Leviathan: Ain't No Air in Space

    k_plev_airouopn2
	
	Sends the party to space. Modified to kill the party if they have no
	spacesuits.
	
    JC 2026-12-24                                                             */
////////////////////////////////////////////////////////////////////////////////

#include "k_inc_debug"
#include "k_inc_utility"

int PARTY_SIZE = 9;

object JC_GetSpaceWaypoint(int nPartyMember);
void JC_LaunchSpaceWalk();
void JC_LaunchHell();
void JC_GoToSpace(object oWP);
void JC_GoToHell(object oWP);
void JC_RemoveParty();

void main() {
	// In space
	if (GetGlobalBoolean("LEV_SPACESUIT")) {
		ClearAllActions();
		ActionOpenDoor(OBJECT_SELF);
	}
	else {
		NoClicksFor(1.0);
		object oAirlock = GetNearestObjectByTag("lev40_airlockin");
		// Has spacesuit
		if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "lev40_spacesuit"))
			|| GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "lev40_dmgdsuit"))) {
			SetGlobalFadeOut(0.0, 1.0);
			DelayCommand(1.0, JC_LaunchSpaceWalk());
			DelayCommand(1.0, ActionOpenDoor(OBJECT_SELF));
			DelayCommand(1.5, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
			DelayCommand(1.0, AssignCommand(oAirlock, ActionCloseDoor(oAirlock)));
		}
		// No spacesuit - warning
		else if (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)) {
			UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);
			BarkString(OBJECT_SELF, 36976);
		}
		// No spacesuit - it's too late
		else {
			NoClicksFor(1.5);
			SetGlobalFadeOut(0.0, 1.0);
			DelayCommand(1.0, JC_LaunchHell());
			DelayCommand(1.0, ActionOpenDoor(OBJECT_SELF));
			DelayCommand(1.5, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
			DelayCommand(1.0, AssignCommand(oAirlock, ActionCloseDoor(oAirlock)));
		}
	}
}

void JC_LaunchSpaceWalk() {
	NoClicksFor(0.5);
	SetGlobalBoolean("LEV_SPACESUIT", TRUE);
	SetGlobalNumber("LEV_SPACEWALK", 45);
	AssignCommand(GetPartyMemberByIndex(0), JC_GoToSpace(GetNearestObjectByTag("lev40_wpairlocka")));
	AssignCommand(GetPartyMemberByIndex(1), JC_GoToSpace(GetNearestObjectByTag("lev40_wpairlockb")));
	AssignCommand(GetPartyMemberByIndex(2), JC_GoToSpace(GetNearestObjectByTag("lev40_wpairlockc")));
	int nCount = GetPartyMemberCount();
	int i;
	for (i = 3; i < nCount; ++i)
		AssignCommand(GetPartyMemberByIndex(i), JC_GoToSpace(GetNearestObjectByTag("lev40_wpairlockc")));
}

void JC_LaunchHell() {
	NoClicksFor(4.0);
	SetPartyLeader(-1);
	AssignCommand(GetPartyMemberByIndex(0), JC_GoToHell(GetNearestObjectByTag("lev40_wpairlocka")));
	AssignCommand(GetPartyMemberByIndex(1), JC_GoToHell(GetNearestObjectByTag("lev40_wpairlockb")));
	AssignCommand(GetPartyMemberByIndex(2), JC_GoToHell(GetNearestObjectByTag("lev40_wpairlockc")));
	int nCount = GetPartyMemberCount();
	int i;
	for (i = 3; i < nCount; ++i)
		AssignCommand(GetPartyMemberByIndex(i), JC_GoToHell(GetNearestObjectByTag("lev40_wpairlockc")));
	DelayCommand(3.0, JC_RemoveParty());
}

void JC_GoToSpace(object oWP) {
	ClearAllEffects();
	ClearAllActions();
	ActionJumpToObject(oWP, FALSE);
	ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, OBJECT_SELF), TRUE);
	ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, OBJECT_SELF), TRUE);
	ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectDisguise(279), OBJECT_SELF, 0.0);
}

void JC_GoToHell(object oWP) {
	ClearAllEffects();
	ClearAllActions();
	ActionJumpToObject(oWP, FALSE);
	ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, OBJECT_SELF), TRUE);
	ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, OBJECT_SELF), TRUE);
	DelayCommand(0.1, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectChoke(), OBJECT_SELF, 2.9));
	DelayCommand(3.0, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(GetCurrentHitPoints()), OBJECT_SELF, 0.0));
	DelayCommand(4.0, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), OBJECT_SELF, 0.0));
}

void JC_RemoveParty() {
	int i;
	for (i = 0; i < PARTY_SIZE; ++i)
		RemovePartyMember(i);
}