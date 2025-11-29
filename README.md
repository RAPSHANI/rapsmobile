# Genetic Algorithm Implementation

This project implements a genetic algorithm to solve the **OneMax problem** - a classic optimization problem where the goal is to maximize the number of 1s in a binary string.

## Features

- **Population-based Evolution**: Maintains a population of candidate solutions
- **Tournament Selection**: Selects parents based on fitness competition
- **Single-point Crossover**: Combines parent chromosomes to create offspring
- **Bit-flip Mutation**: Introduces random changes to maintain diversity
- **Elitism**: Preserves the best individuals across generations

## Installation

```bash
pip install -r requirements.txt
```

## Usage

Run the genetic algorithm:

```bash
python genetic_algorithm.py
```

## Algorithm Parameters

- `population_size`: Number of individuals in each generation (default: 100)
- `chromosome_length`: Length of binary string (default: 50)
- `mutation_rate`: Probability of bit flip per gene (default: 0.01)
- `crossover_rate`: Probability of crossover between parents (default: 0.7)
- `elitism_count`: Number of best individuals preserved (default: 2)
- `max_generations`: Maximum number of generations (default: 100)

## How It Works

1. **Initialization**: Create random population of binary strings
2. **Evaluation**: Calculate fitness (count of 1s) for each individual
3. **Selection**: Choose parents using tournament selection
4. **Crossover**: Combine parents to create offspring
5. **Mutation**: Randomly flip bits to introduce variation
6. **Replacement**: Create new generation with elitism
7. **Repeat**: Continue until optimal solution found or max generations reached

## Example Output

```
Generation 0: Best=35, Avg=25.50, Min=15
Generation 10: Best=42, Avg=38.20, Min=28
Generation 20: Best=47, Avg=44.15, Min=38
...
Optimal solution found at generation 35!

Best Individual: 11111111111111111111111111111111111111111111111111
Best Fitness: 50/50
Success Rate: 100.0%
```
