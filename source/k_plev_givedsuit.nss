////////////////////////////////////////////////////////////////////////////////
/*  Leviathan: Ain't No Air in Space

    k_plev_givedsuit
	
	Gives the player a damaged space suit. Destroys the interactable placeable.
	
    JC 2026-12-24                                                             */
////////////////////////////////////////////////////////////////////////////////

void main() {
	CreateItemOnObject("lev40_dmgdsuit", GetFirstPC(), 1);
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
}