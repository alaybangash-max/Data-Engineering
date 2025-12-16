# Reads a CSV file containing credit card transactions and calculate the average transaction amount.

import csv

def calculate_average_transaction_amount(file_path: str) -> float:
    total_amount = 0.0
    count = 0

    with open(file_path, mode="r", newline="") as file:
        reader = csv.DictReader(file)
        for row in reader:
            total_amount += float(row["TransactionAmount"])
            count += 1

    return total_amount / count if count > 0 else 0.0

if __name__ == "__main__":
    file_path = "credit_card_transactions.csv"
    average_amount = calculate_average_transaction_amount(file_path)
    print(f"Average Transaction Amount: {average_amount:.2f}")