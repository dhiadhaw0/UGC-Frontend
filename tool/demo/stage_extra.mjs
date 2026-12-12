import { seedSetup } from './stage_setup.mjs';
import { seedMarket } from './stage_market.mjs';
import { seedProduction } from './stage_production.mjs';
import { seedProject } from './stage_project.mjs';
import { seedUgc } from './stage_ugc.mjs';
import { seedSocial, seedModeration } from './stage_social.mjs';
export const stages = [['setup', seedSetup], ['market', seedMarket], ['production', seedProduction], ['project', seedProject], ['ugc', seedUgc], ['social', seedSocial], ['moderation', seedModeration]];
