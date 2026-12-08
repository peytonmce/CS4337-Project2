# Devlog

## December 7, 2026 - 11:52 PM

### Initial planning

I have a draft of the scheduler but I want to go through it in smaller parts and test everything. Im going to start with getting the employees and workstations, then work on the min and max requirements and picking employees. After that ill put everything together and test it with the example files.

## December 7, 2026 - 11:52 PM

### Session 1 - Workstations and employees (planning)

For this part im mainly looking at how to get all the workstation information. I need to make sure that stations that are idle dont show up in the list for that shift. Im going to use findall since it seems like the easiest way to get everything into a list.

## December 7, 2026 - 11:52 PM

### Session 1 - Workstations and employees (reflection)

Ran get_stations for all 3 shifts with example-input-1 and findall got everything i expected. Morning only has stations 1 and 2, so station 3 being idle works and it still shows up for evening and night. The employee findall got all 26 people. Next up is the min and max limits.

## December 8, 2026 - 1:37 AM

### Session 2 - Minimum and maximum limits (planning)

Next im working on the minimum and maximum number of workers. I want to have a separate predicate for this so I can figure out how many people are still needed for the stations that havent been filled yet.

## December 8, 2026 - 1:37 AM

### Session 2 - Minimum and maximum limits (reflection)

The recursion adds up the mins and maxes like i wanted, all 4 test queries gave the right answers (0/0, 2/4, 5/10 and false). The slot with min 5 and max 2 gets rejected because of the A =< B check, which is good. It also only gives one answer so it wont mess with backtracking later. In fill im going to use limits on the stations that are left so I know how many people I have to save for them.

## December 8, 2026 - 2:12 AM

### Session 3 - Picking employees (planning)

This part is probably going to be a little harder since I have to keep track of who has already been picked. I also need to check both restrictions before adding someone to a station. If someone cant work there I still need to keep them in the list for another station.

## December 8, 2026 - 2:13 AM

### Session 3 - Picking employees (reflection)

Made a small test file with 4 people where ben cant work station 1 and cal cant work nights, and all 12 checks passed. Picking 0 just gives back everyone as leftover, and the pick and skip cases split people right so nobody shows up in both lists. Ben and cal never got picked where they arent allowed but they still stayed in the leftover list for later. Backtracking gave all 6 pairs for picking 2 and no repeats, and asking for more people than can work just fails. Didnt run into any recursion problems, the length check in the skip case also stops it from trying stuff that cant work.

## December 8, 2026 - 5:22 AM

### Session 4 - Putting the scheduler together (planning)

Now I want to get all the smaller parts working together. The main thing is making sure there are enough people left for the other stations and that nobody gets assigned twice. I also need to split the final list back into the 3 different shifts.

## December 8, 2026 - 5:29 AM

### Session 4 - Putting the scheduler together (reflection)

plan(P) gave a full schedule right away with example-input-1, and its plan(M,E,N) with the right stations in each shift (no station 3 in the morning). I wrote a check that makes sure everyone is used exactly once, the min and max are followed, and nobody is somewhere they want to avoid, and the first 2000 plans from backtracking all passed and were all different. The testing.pl queries like no_work and works_at(P,_,ophelia,1) never came back true, but running them as one big query just keeps searching (I stopped them after 60 seconds) since there are a ton of possible plans. So I didnt find a bug but I also cant say it checked every plan, the 2000 plans I checked are all early in the search. Next is running the other example files and some edge cases.

## December 8, 2026 - 9:52 AM

### Session 5 - Final testing and cleanup (planning)

The main code is together now so I want to run all the example files and make sure everything works. Im also going to test a few smaller cases that arent in the examples just to make sure I didnt miss anything. After that I need to finish the readme and check the git repo.

## December 8, 2026 - 10:03 AM

### Session 5 - Final testing and cleanup (reflection)

Ran all 5 example files in separate swipl processes and they matched what I expected, 1, 3, 4 and 5 make valid plans and 2 is false (station 5 has min 3 and max 1). For the extra tests, not enough people, too many people and someone who cant work any shift all gave false, exactly enough gave 6 plans, the always idle station never showed up, and having no restriction facts at all still worked with 36 plans. Every plan from those tests passed my check. My first try at the example runner just hung because swipl ate the file name, so I fixed that, but I didnt have to change project2.pl at all. The readme is done and has the steps for running it from the command line.
