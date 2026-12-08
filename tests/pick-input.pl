% small test input for pick
employee(amy).
employee(ben).
employee(cal).
employee(dee).

workstation(1,1,2).
workstation(2,1,3).

% ben cant work at station 1
avoid_workstation(ben,1).

% cal cant work nights
avoid_shift(cal,night).
