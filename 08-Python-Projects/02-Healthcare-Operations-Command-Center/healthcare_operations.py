while True:

    print("\n========================================")
    print("   HEALTHCARE OPERATIONS COMMAND CENTER")
    print("========================================")

    print("\n+ Total completed cases")
    print("- Compare planned vs completed cases")
    print("* Calculate total service capacity")
    print("/ Calculate average daily throughput")

    operator = input("\nPlease select an operation: ").strip()

    if operator == '+':

        values = input("Enter weekly completed cases separated by commas: ").strip()

        split_values = values.split(',')

        converted_values = [float(val) for val in split_values]

        print("Total completed cases:", sum(converted_values))

    elif operator == '-':

        planned = float(input("Enter planned cases: "))
        completed = float(input("Enter completed cases: "))

        print(f"Pending cases: {planned - completed}")
        print(f"Difference in reverse: {completed - planned}")

    elif operator == '*':

        values = input("Enter number of clinics and capacity per clinic, separated by comma: ").strip()

        split_values = values.split(',')

        converted_values = [float(val) for val in split_values]

        result = 1

        for val in converted_values:
            result = result * val

        print("Total service capacity:", result)

    elif operator == '/':

        total_cases = float(input("Enter total completed cases: "))
        working_days = float(input("Enter number of working days: "))

        if working_days != 0:
            print(f"Average daily throughput: {total_cases / working_days}")
        else:
            print("Working days cannot be zero!")

    else:
        print("Invalid operation. Please select again.")

    res = input("\nPress any key to continue or 's' to stop: ").strip().lower()

    if res == 's':
        print("Healthcare Operations Command Center closed.")
        break
