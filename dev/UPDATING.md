# Following the updates of the game

The texts of the addon rest on the data of the Forever client. When a new build comes out, these scripts tell what it changes. They
need Python 3.10 or later and nothing else, on any system.

```sh
python3 dev/update/fetch.py --check          # is there a newer build than the one the addon knows?
python3 dev/update/fetch.py                  # downloads its tables (about 5 minutes the first time)
python3 dev/update/report.py <build>         # what is new, gone, renamed or moved
```

| The report says | What to do |
|---|---|
| **Places renamed** | `report.py <build> --fix` writes the new names into every language |
| **New quests** | `report.py <build> --titles` names them. Read them, keep those that tell a story, write them (below) |
| **Quests that have a text at last** (`--blank`) | Some thousand quests of Forever were only known by their number: read them too |
| **Facts whose quest is gone** | Remove the fact from `Deeds.lua` and from the packs, unless another quest proves it |
| **New places** | Write a draft for those that have something to say (below) |
| **A new famous weapon** (nothing tells: look at the patch notes) | Its id in `FAMOUS`, `Gear.lua`, and a `piece(...)` in each `GearTexts.lua` |
| **New maps** | A new land needs its texts in `Places.lua`, in every language |
| **New factions, statistics** | See whether they deserve a fact in `Deeds.lua` |
| **Feasts moved or new** | Set their dates in `FEASTS`, `World.lua` |

The functions of the game change too. `dev/update/api.py` compares those the addon uses with the client's own documentation, and
with that of the test realm before a new version comes out; its first lines say how. Once nothing is unknown there, add the new
version to `## Interface` in `ForeverRP.toc`.

The texts of the emotes are the client's: `python3 -I dev/gen_emote_texts.py dev/update/cache/<build>` writes them again.

## Writing what is new

1. **Extract the facts.** What the tooltip of the quest, of the person or of the place says: who, where, what is done. Nothing from
   memory. `dev/update/cache/` keeps the game's texts: **they never go into the repository**.
2. **Write** in each of the nine languages, from the facts and not from another language, after [LANGUAGES.md](LANGUAGES.md). For a deed:
   a sentence a witness could say, and its *matter*, the name the character gives it. If several quests prove the same deed, each one
   alone must make the whole sentence true.
3. **Have it read** by someone else, against the facts. When AI models write, the one who reads is never the one who wrote.
4. **Add** it to the packs, all languages at once:

   ```sh
   python3 dev/update/add.py deeds|people|spots|books <folder> [build]
   ```

   The script gives the format of the files. New deeds form a new *edition*: a character who did them long ago gets neither a date
   nor a page in the journal for them.
5. **Test**: `cd dev && npm test`, then play.
6. **Close**: run `report.py <build> --titles` at least once, then `report.py <build> --accept`, which notes in `dev/update/known.json` that everything up to this build was looked at. Commit it with the
   texts, and say in [CHANGELOG.md](../CHANGELOG.md) what the player gains.

`known.json` holds ids only: the build, the places, factions, statistics and maps already seen, and what became of each quest (told, step of a
story, nothing to tell...).

Sources: the client's tables come from [wago.tools](https://wago.tools), the tooltips from [Wowhead](https://www.wowhead.com). Both are asked slowly, and
each answer is kept: please leave it so.
