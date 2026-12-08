# Project 2 - Prolog Scheduler

## What project2.pl does

project2.pl makes a work schedule. It reads the employees and workstations from an input file and puts every employee at exactly one workstation for one shift (morning, evening or night).

It follows these rules:

- every station gets between its min and max number of people
- stations that are idle for a shift are left out of that shift
- nobody is put at a workstation they want to avoid
- nobody is put on a shift they want to avoid

The answer looks like `plan(Morning, Evening, Night)`, where each shift is a list of `workstation(Number, People)`. If there is no way to make a schedule, `plan(Plan)` gives `false`.

## What testing.pl does

testing.pl has some helper predicates for checking a plan:

- `works_at(Plan, Shift, Worker, Station)` - true if the worker is at that station during that shift
- `no_work(Plan, Worker)` - true if someone didnt get assigned anywhere
- `double_work(Plan, Worker)` - true if someone got assigned more than once

## The example files

example-input-1.pl to example-input-5.pl are sample inputs. Each one has `employee/1` and `workstation/3` facts, and can also have `workstation_idle/2`, `avoid_workstation/2` and `avoid_shift/2` facts.

- example-input-1.pl - makes a plan
- example-input-2.pl - no plan (`false`), station 5 has a min of 3 and a max of 1
- example-input-3.pl - makes a plan
- example-input-4.pl - makes a plan
- example-input-5.pl - makes a plan

## How to run it

Start SWI-Prolog from this folder:

```bash
swipl
```

Then load the files and ask for a plan:

```prolog
[project2].
['example-input-1.pl'].
[testing].
plan(Plan).
```

After a plan shows up, press the semicolon key (`;`) to get another possible schedule. Press enter (or `.`) to stop. If the lists get cut off with `|...`, press `w` before `;` to see the whole plan.

You can also use the testing.pl predicates, for example:

```prolog
plan(P), works_at(P, morning, Who, 1).
```

Only load one example file per swipl session. To try a different example, type `halt.` and start swipl again.

## Tests folder

The tests folder has the tests I used while building this. Run them from this folder, for example:

```bash
swipl -q -g run -t halt tests/session1.pl
swipl -q -g run -t halt tests/session2.pl
swipl -q -g run -t halt tests/session3.pl
swipl -q -g run -t halt tests/session4.pl
swipl -q tests/run-example.pl -- example-input-1.pl
swipl -q tests/count-plans.pl -- tests/extra/3-exact.pl
```

- session1.pl to session4.pl test each part (stations, limits, picking, the full plan)
- check.pl checks that a plan follows all the rules
- run-example.pl runs one example file and checks the plan
- count-plans.pl finds every plan for a small input and checks all of them
- pick-input.pl and the extra folder are small inputs for edge cases

Note: session4.pl takes about 6 minutes because it lets some long searches run for 60 seconds each.
