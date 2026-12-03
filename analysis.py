import pandas as pd

# 1. Load data
data = {
    'project_type': ['2BHK', 'Kitchen', 'Office', 'Villa', '2BHK', 'Kitchen'],
    'quotation_value': [850000, 350000, 1200000, 2500000, 900000, 400000],
    'actual_cost': [680000, 310000, 950000, 2000000, 780000, 350000],
    'revisions': [1, 4, 2, 0, 3, 2],
    'planned_days': [45, 20, 60, 90, 45, 22],
    'actual_days': [48, 25, 75, 92, 58, 24]
}

df = pd.DataFrame(data)

# 2. Calculate Profit and Delay
df['profit'] = df['quotation_value'] - df['actual_cost']
df['profit_percent'] = (df['profit'] * 100 / df['quotation_value']).round(2)
df['delay_days'] = df['actual_days'] - df['planned_days']

# 3. Show result
print(df)
print("\nAverage Profit % by Type:")
print(df.groupby('project_type')['profit_percent'].mean().round(2))
print("\nAverage Delay by Revisions:")
print(df.groupby('revisions')['delay_days'].mean())
print("\n--- Code Runs Successfully ---")
