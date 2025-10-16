# Family Tree Program in Prolog

## Overview
This project implements a **Family Tree Program** in **Prolog** to demonstrate logical inference, recursion, and relationship queries.  
It defines base facts (`parent/2`, `male/1`, `female/1`) and derives relationships such as `grandparent/2`, `sibling/2`, `cousin/2`, and `descendant/2`.

---

## Setup and Execution

### 1. Install SWI-Prolog

#### On Ubuntu / WSL
```bash
sudo apt update
sudo apt install swi-prolog
```

### 2. Run the Program
```bash
swipl

consult('FamilyRelationship.pl').
```

### 3. Testing
Use the test queries located in SampleQueries.txt
Copy paste them into the shell and see the output right below. Example:
```bash
children(john, L).
L = [mary, mark].
```
