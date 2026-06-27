A reusable csv/tsv parser base tailored to my needs so I don't have to keep writing the same stuff each time I need a parser

- A general csv parser that's reusable
- So I don't have to keep looking up or writing boilerplate
- Use optparse
  - `--s1` `--s2` `--s3` are the options for slurping files
    - or maybe `--slurp`/`-s` with multiple files possible?
  - `--p1` `--p2` `--p3` are the options for progressive reading files (line by line)
    - or maybe `--progressive`/`-p` with multiple files possible?
- Do the slurps before the progressives
- Include an easy way in the code to specify headers or not
  - Assume headers by default?
- What other things can I build in?
  - Maybe some misc helper functions, like `mark_up_pct()` and `mark_up_amt()`
  - Maybe some default parsings, like the monsoon one?
- Try to keep it to one smallish file so it's easy to understand AND easy to move from place to place?
  - Maybe if you have any complicated things, like a default monsoon processor, it can be a separate file that you need to `#include`?
    - Would this need a plugin system? Or is that overkill?
- Can it be designed in such a way that it becomes the base file in all my processors?
  - Use the same base file in all processors with only minor tweaks between them
    - Like renaming `--p1` to be relevant
  - Use additional files for the main differences


