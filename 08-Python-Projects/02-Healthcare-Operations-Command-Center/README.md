# Healthcare Operations Command Center
### A Beginner Python Project | Healthcare Operations & Data Management

## 1. Project Overview

The Healthcare Operations Command Center is an interactive, command-line Python application that performs basic operational calculations in a simulated healthcare environment.

It demonstrates how Python fundamentals can be applied to simple operational scenarios, including completed case volumes, planned-versus-completed comparisons, clinic service capacity, and average daily throughput.

> **Note:** This is a learning project using fictional data. It is not connected to real patient records or healthcare systems.

## 2. Execution Evidence

The application was run in PyCharm and tested with the following scenarios:

- Adding weekly completed-case figures
- Calculating total clinic service capacity
- Checking that division by zero is prevented
- Exiting the application successfully

A genuine PyCharm execution screenshot will be embedded here once the original image is uploaded in its binary format.

## 3. Business Scenario

Imagine coordinating operations across multiple healthcare clinics. You need a lightweight tool to perform routine calculations without manually working through each figure.

The application provides four operations through an interactive menu.

## 4. Key Features

| Operation | What it does |
|---|---|
| Total completed cases (+) | Adds multiple weekly case volumes |
| Planned vs. completed (-) | Calculates the difference between planned and completed cases |
| Total service capacity (*) | Multiplies clinic count by capacity per clinic (or other entered factors) |
| Average daily throughput (/) | Divides completed cases by working days |
| Input check | Prevents division by zero |
| Interactive menu | Allows repeated calculations until the user exits |

## 5. Sample Calculations

**Completed cases**

- Input: `120, 150, 130, 100`
- Output: `500.0` completed cases

**Planned vs. completed**

- Planned: `600`
- Completed: `500`
- Pending cases: `100.0`

**Service capacity**

- Clinics: `4`
- Capacity per clinic: `50`
- Output: `200.0` cases

**Average daily throughput**

- Completed cases: `500`
- Working days: `5`
- Output: `100.0` cases per day

## 6. Python Concepts Practised

- `while` and `for` loops
- `if`, `elif`, and `else` conditional statements
- Nested conditional statements
- Variables and numeric data types
- User input with `input()`
- Type conversion with `float()`
- String methods: `strip()`, `split()`, and `lower()`
- Lists and list comprehensions
- The built-in `sum()` function
- An accumulator pattern for multiplication
- f-strings for formatted output
- `break` to exit a loop

## 7. Technology

- **Language:** Python
- **IDE:** PyCharm
- **Interface:** Command line

No third-party packages are required.

## 8. Run the Project

1. Download or clone this repository.
2. Open the project folder in PyCharm or another Python IDE.
3. Run `healthcare_operations.py`.
4. Select an operation from the menu and enter the requested values.
5. Enter `s` when prompted to stop the application.

## 9. Learning Objective

The goal of this project was to consolidate beginner Python concepts by applying them to a practical, fictional healthcare operations scenario. It is part of an ongoing learning journey connecting healthcare operations, project management, and technology.

## 10. Potential Future Enhancements

- Store operational inputs and results in files.
- Generate simple operational summaries.
- Track multiple clinics and performance indicators.
- Add stronger input validation.
- Build a graphical user interface.

---

**Project type:** Beginner Python learning project  
**Domain scenario:** Healthcare operations  
**Author:** Healthcare Operations & Project Management Portfolio
