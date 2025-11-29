#!/usr/bin/env python3
"""
🧬 Genetic Algorithm Implementation
===================================
A genetic algorithm to evolve a target string through natural selection.
"""

import random
import string
from dataclasses import dataclass
from typing import List, Callable

# Configuration
TARGET = "HELLO WORLD"
POPULATION_SIZE = 100
MUTATION_RATE = 0.01
ELITE_SIZE = 10
MAX_GENERATIONS = 1000

GENE_POOL = string.ascii_uppercase + " "


@dataclass
class Individual:
    """Represents an individual in the population."""
    genes: str
    fitness: float = 0.0

    def __post_init__(self):
        self.fitness = self.calculate_fitness()

    def calculate_fitness(self) -> float:
        """Calculate fitness as percentage of matching characters."""
        if len(self.genes) != len(TARGET):
            return 0.0
        matches = sum(1 for a, b in zip(self.genes, TARGET) if a == b)
        return matches / len(TARGET)


def create_individual() -> Individual:
    """Create a random individual."""
    genes = ''.join(random.choice(GENE_POOL) for _ in range(len(TARGET)))
    return Individual(genes)


def create_population(size: int) -> List[Individual]:
    """Create initial population of random individuals."""
    return [create_individual() for _ in range(size)]


def select_parent(population: List[Individual]) -> Individual:
    """Tournament selection - pick best from random subset."""
    tournament_size = 5
    tournament = random.sample(population, tournament_size)
    return max(tournament, key=lambda x: x.fitness)


def crossover(parent1: Individual, parent2: Individual) -> str:
    """Single-point crossover between two parents."""
    point = random.randint(1, len(TARGET) - 1)
    return parent1.genes[:point] + parent2.genes[point:]


def mutate(genes: str) -> str:
    """Randomly mutate genes based on mutation rate."""
    mutated = list(genes)
    for i in range(len(mutated)):
        if random.random() < MUTATION_RATE:
            mutated[i] = random.choice(GENE_POOL)
    return ''.join(mutated)


def evolve(population: List[Individual]) -> List[Individual]:
    """Evolve population to next generation."""
    # Sort by fitness (descending)
    population.sort(key=lambda x: x.fitness, reverse=True)
    
    # Keep elite individuals
    new_population = [Individual(ind.genes) for ind in population[:ELITE_SIZE]]
    
    # Breed rest of population
    while len(new_population) < POPULATION_SIZE:
        parent1 = select_parent(population)
        parent2 = select_parent(population)
        child_genes = crossover(parent1, parent2)
        child_genes = mutate(child_genes)
        new_population.append(Individual(child_genes))
    
    return new_population


def display_progress(generation: int, best: Individual, avg_fitness: float):
    """Display current generation stats."""
    bar_length = 30
    filled = int(bar_length * best.fitness)
    bar = "█" * filled + "░" * (bar_length - filled)
    print(f"Gen {generation:4d} │ {bar} │ Best: \"{best.genes}\" │ Fit: {best.fitness:.1%} │ Avg: {avg_fitness:.1%}")


def run_genetic_algorithm():
    """Main genetic algorithm loop."""
    print("\n" + "═" * 80)
    print("🧬 GENETIC ALGORITHM - Evolving Target String")
    print("═" * 80)
    print(f"   Target: \"{TARGET}\"")
    print(f"   Population: {POPULATION_SIZE} │ Mutation Rate: {MUTATION_RATE} │ Elite Size: {ELITE_SIZE}")
    print("═" * 80 + "\n")
    
    population = create_population(POPULATION_SIZE)
    
    for generation in range(MAX_GENERATIONS):
        # Calculate stats
        best = max(population, key=lambda x: x.fitness)
        avg_fitness = sum(ind.fitness for ind in population) / len(population)
        
        # Display progress every 10 generations or when fitness improves significantly
        if generation % 10 == 0 or best.fitness == 1.0:
            display_progress(generation, best, avg_fitness)
        
        # Check for solution
        if best.fitness == 1.0:
            print("\n" + "═" * 80)
            print(f"🎉 SUCCESS! Evolved \"{TARGET}\" in {generation} generations!")
            print("═" * 80 + "\n")
            return best, generation
        
        # Evolve to next generation
        population = evolve(population)
    
    best = max(population, key=lambda x: x.fitness)
    print(f"\n⚠️  Max generations reached. Best: \"{best.genes}\" (Fitness: {best.fitness:.1%})")
    return best, MAX_GENERATIONS


if __name__ == "__main__":
    random.seed(42)  # For reproducibility
    run_genetic_algorithm()
