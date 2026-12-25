////////////////////////////////////////////////////////////////////////////////
/*  Leviathan: Ain't No Air in Space

    k_plev_dmgdsuit
	
	Damaged space suit heartbeat script. Damages party members when they are in
	space without the good space suit.
	
    JC 2026-12-24                                                             */
////////////////////////////////////////////////////////////////////////////////

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 0)) {
		// In space
		if (GetGlobalBoolean("LEV_SPACESUIT")) {
			if (!GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "lev40_spacesuit"))) {
				int nCount = GetPartyMemberCount();
				int i;
				for (i = 0; i < nCount; ++i) {
					ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(d12(), DAMAGE_TYPE_UNIVERSAL), GetPartyMemberByIndex(i));
				}
			}
		}
	}
	// Setup
	else {
		SetLocalBoolean(OBJECT_SELF, 0, TRUE);
	}
}