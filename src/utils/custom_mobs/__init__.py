
# Imports
from .boss.stardust_guardian import main as stardust_guardian_main
from .boss.stardust_pillar import main as stardust_pillar_main
from .boss.stoup_army import main as stoup_army_main
from .boss.ultimate_dragon import main as ultimate_dragon_main
from .cavern_mobs import main as cavern_mobs_main
from .celestial_mobs import main as celestial_mobs_main
from .drops import write_mob_drops
from .dungeon_mobs import main as dungeon_mobs_main
from .stardust_mobs import main as stardust_mobs_main
from .technical import main as technical_main


# Functions
def setup_custom_mobs() -> None:
	technical_main()
	stoup_army_main()
	cavern_mobs_main()
	celestial_mobs_main()
	stardust_mobs_main()
	stardust_pillar_main()
	dungeon_mobs_main()
	stardust_guardian_main()
	ultimate_dragon_main()
	write_mob_drops()

