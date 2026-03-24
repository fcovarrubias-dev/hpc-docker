import torch
import time

print("Starting AI workload")

x = torch.randn(3000,3000)
y = torch.mm(x,x)

time.sleep(2)

print("Computation finished")
