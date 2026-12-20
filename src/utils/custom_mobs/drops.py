
# Imports
from stewbeet.core import Item, Mem
from stewbeet.plugins.custom_recipes.unjank import background, recipe_hint, write_category
from stouputils.typing import JsonDict

# Constants
MOBS: dict[str, tuple[str, str]] = {
	"cavern_dimension": ("Cavern mobs", "cavern_portal"),
	"celestial_dimension": ("Celestial mobs", "celestial_portal"),
	"dungeon_dimension": ("Dungeon mobs", "stardust_dungeon_portal"),
	"stardust_dimension": ("Stardust Soldier or Evoker", "stardust_soldier"),
	"stardust_bat": ("Stardust Bat", "stardust_bat"),
	"stardust_guardian": ("Stardust Guardian", "stardust_guardian"),
	"stardust_pillar": ("Stardust Pillar", "stardust_pillar"),
	"stoup_army": ("Stoup Army", "minecraft:wolf_spawn_egg"),
	"stoupy": ("Stoupy", "stoupegg"),
	"ultimate_dragon": ("Ultimate Dragon", "ultimate_dragon_egg"),
}


# Functions
def write_mob_drops() -> None:
	tables = Mem.ctx.data[Mem.ctx.project_id].loot_tables
	recipes: dict[str, JsonDict] = {}
	for mob in MOBS:
		for pool in tables[f"entities/{mob}"].data["pools"]:
			entries: list[JsonDict] = pool["entries"]
			if entries[0].get("value") == "stardust:random_seed":
				# Reading .data on the source file would reformat it in the pack.
				entries = tables["random_seed"].copy().data["pools"][0]["entries"]

			for entry in entries:
				result: str = entry.get("name") or entry["value"]
				lore = pool_lore(pool, entries, entry)
				item = result.rpartition("/")[2].removeprefix("minecraft:")
				recipes[f"{mob}/{item}"] = drop_slots(mob, entry, lore)

	# The egg spawns once at the dragon, outside the per-player reward pool.
	egg = Item.from_id("ultimate_dragon_egg").loot_table
	recipes["ultimate_dragon/ultimate_dragon_egg"] = drop_slots("ultimate_dragon", {"value": egg}, [recipe_hint("One per boss")])
	write_category(owner="stewbeet", name="mob_drops", recipes=recipes, category={
		"title": "Mob Drops", "icon": {"type": "unjank:item", "item": {"id": "minecraft:zombie_head"}}, "workstations": [],
		"background": background("pulverizing", 82, 36),
		"slots": {"mob": {"role": "input", "x": 1, "y": 9}, "result": {"role": "output", "x": 61, "y": 9}},
	})


def amount(count: int | JsonDict) -> str:
	return str(count) if isinstance(count, int) else f"{count['min']}-{count['max']}"


def pool_lore(pool: JsonDict, entries: list[JsonDict], entry: JsonDict) -> list[JsonDict]:
	lore: list[JsonDict] = []
	condition = pool.get("condition", {})
	for term in condition.get("terms", [condition]):
		if term.get("type") == "minecraft:killed_by_player":
			lore.append(recipe_hint("Player kill required"))
		elif term.get("type") == "minecraft:random_chance":
			lore.append(recipe_hint("Chance", f"{term['chance']:.0%}"))
		elif term.get("type") == "minecraft:inverted":
			lore.append(recipe_hint("Outside", term["term"]["predicate"]["dimension"]))

	if pool["rolls"] != 1:
		lore.append(recipe_hint("Pool rolls", amount(pool["rolls"])))
	if any("condition" in option for option in entries):
		lore.append(recipe_hint("Equal chance among eligible drops"))
		if "condition" in entry:
			lore.append(recipe_hint("Eligible rolls", f"{entry['condition']['chance']:.0%}"))
	elif len(entries) > 1:
		total = sum(option.get("weight", 1) for option in entries)
		lore.append(recipe_hint("Chance per roll", f"{entry.get('weight', 1)}/{total}"))
	return lore


def drop_slots(mob: str, entry: JsonDict, lore: list[JsonDict]) -> JsonDict:
	name, icon = MOBS[mob]
	count: int | JsonDict = 1
	for modifier in entry.get("modifier", []):
		if modifier["type"] == "minecraft:set_count":
			count = modifier["count"]
			lore.append(recipe_hint("Amount per drop", amount(count)))
		elif modifier["type"] == "minecraft:enchanted_count_increase":
			lore.append(recipe_hint("Looting bonus per level", amount(modifier["count"])))

	item = None if icon.startswith("minecraft:") else Item.from_id(icon)
	components = {
		"minecraft:item_name": name,
		"minecraft:item_model": item.item_model if item else icon,
		"minecraft:lore": [*lore, *item.components["lore"]] if item else lore,
	}

	if "name" in entry:
		source: JsonDict = {"type": "unjank:item", "item": {"id": entry["name"]}}
	else:
		table: str = entry["value"]
		source = {"type": "unjank:loot", "loot": table if table.startswith("#") else [table]}
	return {
		"mob": {"source": {"type": "unjank:item", "item": {"id": "minecraft:zombie_head", "components": components}}},
		"result": {"source": source, "count": max(1, count if isinstance(count, int) else count["min"])},
	}

