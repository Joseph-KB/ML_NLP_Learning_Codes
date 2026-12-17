import subprocess

result = subprocess.run(["uv pip list | wc -l"], shell= True, capture_output=True, text=True)
print(result)
line_count = int(result.stdout.strip())
# print(result)
print("No of pip packages: ", line_count)