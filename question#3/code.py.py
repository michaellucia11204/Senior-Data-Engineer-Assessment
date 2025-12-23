import csv
import os

script_dir = os.path.dirname(os.path.abspath(__file__))

csv_path = os.path.join(script_dir, 'transactions.csv')

total_amount = 0.0
transaction_count = 0

with open(csv_path, mode='r', newline='') as file:
    reader = csv.DictReader(file)
    for row in reader:
        total_amount += float(row['TransactionAmount'])
        transaction_count += 1

average_amount = total_amount / transaction_count if transaction_count > 0 else 0
print(f"Average Transaction Amount: {average_amount}")
