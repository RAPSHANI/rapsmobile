"""
Genetic Algorithm Implementation
Solves the OneMax problem: maximize the number of 1s in a binary string
"""

import random
import numpy as np
from typing import List, Tuple, Callable


class GeneticAlgorithm:
    def __init__(
        self,
        population_size: int = 100,
        chromosome_length: int = 50,
        mutation_rate: float = 0.01,
        crossover_rate: float = 0.7,
        elitism_count: int = 2,
        max_generations: int = 100
    ):
        """
        Initialize the Genetic Algorithm
        
        Args:
            population_size: Number of individuals in the population
            chromosome_length: Length of each chromosome (binary string)
            mutation_rate: Probability of mutation for each gene
            crossover_rate: Probability of crossover between parents
            elitism_count: Number of best individuals to preserve
            max_generations: Maximum number of generations to run
        """
        self.population_size = population_size
        self.chromosome_length = chromosome_length
        self.mutation_rate = mutation_rate
        self.crossover_rate = crossover_rate
        self.elitism_count = elitism_count
        self.max_generations = max_generations
        self.population = []
        self.fitness_history = []
        self.best_individual = None
        self.best_fitness = 0
        
    def initialize_population(self) -> List[List[int]]:
        """Create initial random population"""
        return [[random.randint(0, 1) for _ in range(self.chromosome_length)] 
                for _ in range(self.population_size)]
    
    def fitness_function(self, chromosome: List[int]) -> int:
        """
        Fitness function for OneMax problem
        Returns the count of 1s in the chromosome
        """
        return sum(chromosome)
    
    def selection(self, population: List[List[int]], fitnesses: List[int]) -> List[int]:
        """
        Tournament selection - select best from random subset
        """
        tournament_size = 3
        tournament = random.sample(list(zip(population, fitnesses)), tournament_size)
        return max(tournament, key=lambda x: x[1])[0]
    
    def crossover(self, parent1: List[int], parent2: List[int]) -> Tuple[List[int], List[int]]:
        """
        Single-point crossover
        """
        if random.random() < self.crossover_rate:
            point = random.randint(1, self.chromosome_length - 1)
            child1 = parent1[:point] + parent2[point:]
            child2 = parent2[:point] + parent1[point:]
            return child1, child2
        return parent1.copy(), parent2.copy()
    
    def mutate(self, chromosome: List[int]) -> List[int]:
        """
        Bit-flip mutation
        """
        mutated = chromosome.copy()
        for i in range(len(mutated)):
            if random.random() < self.mutation_rate:
                mutated[i] = 1 - mutated[i]  # Flip bit
        return mutated
    
    def evolve(self) -> dict:
        """
        Run the genetic algorithm
        
        Returns:
            Dictionary with results including best individual and fitness history
        """
        # Initialize population
        self.population = self.initialize_population()
        
        for generation in range(self.max_generations):
            # Calculate fitness for all individuals
            fitnesses = [self.fitness_function(ind) for ind in self.population]
            
            # Track best individual
            max_fitness_idx = fitnesses.index(max(fitnesses))
            if fitnesses[max_fitness_idx] > self.best_fitness:
                self.best_fitness = fitnesses[max_fitness_idx]
                self.best_individual = self.population[max_fitness_idx].copy()
            
            # Store statistics
            avg_fitness = np.mean(fitnesses)
            self.fitness_history.append({
                'generation': generation,
                'best_fitness': max(fitnesses),
                'avg_fitness': avg_fitness,
                'min_fitness': min(fitnesses)
            })
            
            # Print progress
            if generation % 10 == 0:
                print(f"Generation {generation}: Best={max(fitnesses)}, "
                      f"Avg={avg_fitness:.2f}, Min={min(fitnesses)}")
            
            # Check if optimal solution found
            if max(fitnesses) == self.chromosome_length:
                print(f"\nOptimal solution found at generation {generation}!")
                break
            
            # Create new population
            new_population = []
            
            # Elitism - keep best individuals
            elite_indices = sorted(range(len(fitnesses)), 
                                 key=lambda i: fitnesses[i], 
                                 reverse=True)[:self.elitism_count]
            for idx in elite_indices:
                new_population.append(self.population[idx].copy())
            
            # Generate offspring
            while len(new_population) < self.population_size:
                parent1 = self.selection(self.population, fitnesses)
                parent2 = self.selection(self.population, fitnesses)
                
                child1, child2 = self.crossover(parent1, parent2)
                
                child1 = self.mutate(child1)
                child2 = self.mutate(child2)
                
                new_population.append(child1)
                if len(new_population) < self.population_size:
                    new_population.append(child2)
            
            self.population = new_population
        
        return {
            'best_individual': self.best_individual,
            'best_fitness': self.best_fitness,
            'fitness_history': self.fitness_history,
            'generations': len(self.fitness_history)
        }


def main():
    """Run the genetic algorithm"""
    print("=" * 60)
    print("GENETIC ALGORITHM - OneMax Problem")
    print("=" * 60)
    print("\nObjective: Maximize the number of 1s in a binary string\n")
    
    # Create and run GA
    ga = GeneticAlgorithm(
        population_size=100,
        chromosome_length=50,
        mutation_rate=0.01,
        crossover_rate=0.7,
        elitism_count=2,
        max_generations=100
    )
    
    print(f"Parameters:")
    print(f"  Population Size: {ga.population_size}")
    print(f"  Chromosome Length: {ga.chromosome_length}")
    print(f"  Mutation Rate: {ga.mutation_rate}")
    print(f"  Crossover Rate: {ga.crossover_rate}")
    print(f"  Elitism Count: {ga.elitism_count}")
    print(f"  Max Generations: {ga.max_generations}")
    print("\n" + "=" * 60 + "\n")
    
    results = ga.evolve()
    
    print("\n" + "=" * 60)
    print("RESULTS")
    print("=" * 60)
    print(f"\nBest Individual: {''.join(map(str, results['best_individual']))}")
    print(f"Best Fitness: {results['best_fitness']}/{ga.chromosome_length}")
    print(f"Success Rate: {results['best_fitness']/ga.chromosome_length*100:.1f}%")
    print(f"Generations Run: {results['generations']}")
    print("\n" + "=" * 60)


if __name__ == "__main__":
    main()
