/*
 * DisDev IPL - every GTA V interior and map state for FiveM (standalone)
 * By DisDev - Discord: https://discord.gg/DrSNm7w7tP - https://github.com/Skyrise-Off/disdev-ipl
 * MIT License - see LICENSE. Not affiliated with or endorsed by Rockstar Games or Take-Two Interactive.
 */
// Phosphor glyph of each family of the catalogue (neutral picture card, family list). Unknown family = house.
const ICONS: Record<string, string> = {
  world: 'globe-hemisphere-west',
  story: 'film-strip',
  northyankton: 'snowflake',
  gtao: 'buildings',
  highlife: 'city',
  apartment: 'house-line',
  heist: 'anchor',
  executive: 'briefcase',
  biker: 'motorcycle',
  importexport: 'car',
  gunrunning: 'crosshair',
  smuggler: 'airplane-tilt',
  doomsday: 'radioactive',
  afterhours: 'vinyl-record',
  arena: 'trophy',
  casino: 'poker-chip',
  casinoheist: 'diamond',
  summer: 'sun',
  cayoperico: 'island',
  tuner: 'gauge',
  contract: 'detective',
  enterprises: 'factory',
  drugwars: 'flask',
  mercenaries: 'airplane',
  chopshop: 'wrench',
  bounties: 'target',
  sabotage: 'building-office',
  moneyfronts: 'storefront',
  mansions: 'house',
  kortz: 'vault',
};

export const familyIcon = (family: string): string => ICONS[family] ?? 'house';
