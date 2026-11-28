"""Script that plots the binomial likelihood function for different values of n and k."""
import numpy as np
import matplotlib.pyplot as plt
from scipy.special import comb
from asd import utils

# Define parameters
K1 = 1
K2 = 0
N = 1
K3 = 25
xx = np.linspace(0, 1, 1000)

def binomial_pmf(k, n, p):
    """
    Compute binomial probability mass function for k successes
    in n trials given success probability p.
    """

    return comb(n, k) * (p ** k) * ((1 - p) ** (n - k))

# Generate plot
fig, ax = utils.pgf_generator(figsize=(5.5, 3.5))

ax.plot(xx, binomial_pmf(K1, N, xx), label=r'$L_{n=1,k=1}$', lw=1.0, linestyle='--')
ax.plot(xx, binomial_pmf(K2, N, xx), label=r'$L_{n=1,k=0}$', lw=1.0, linestyle=':')
ax.plot(xx, binomial_pmf(K3, 50*N, xx), label=r'$L_{n=50,k=25}$', lw=1.0, linestyle='-.')

ax.set_xticks([0,0.5,1])
ax.set_xticklabels([0,0.5,1])
ax.set_yticks([0,1])
ax.set_yticklabels([0,1])
ax.set_xlabel(r'$p$')
ax.set_ylabel(r'$L(p)$')

ax.legend(loc='upper center')
ax.grid(True, linestyle=':', alpha=0.3)

plt.savefig("images/binomial_likelihood.pgf", bbox_inches='tight')
plt.close()
