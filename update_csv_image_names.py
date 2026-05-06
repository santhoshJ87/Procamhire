import matplotlib.pyplot as plt
import numpy as np

# First 10 normalized data points (Xi)
Xi = [0.0044, 0.0097, 0.0301, 0.0575, 0.0775,
      0.0805, 0.1059, 0.1111, 0.1313, 0.1502]

n = len(Xi)

# Empirical CDF values (i/n)
Fn = [(i+1)/n for i in range(n)]

# Theoretical CDF for uniform distribution
x = np.linspace(0, 1, 100)
Fx = x

# Staircase plot
plt.step(Xi, Fn, where='post', label="Empirical CDF Fn(x)", linewidth=2)

# Points on staircase
plt.scatter(Xi, Fn)

# Theoretical line F(x)=x
plt.plot(x, Fx, color='red', label="Theoretical CDF F(x)=x")

plt.xlabel("Xi")
plt.ylabel("F(x)")
plt.title("Kolmogorov–Smirnov Staircase Plot")
plt.legend()
plt.grid(True)

plt.show()