# Baenk 🏋️

**CPU-intensive benchmark functions for Elixir and Benchee**

Baenk is a collection of intentionally inefficient algorithms designed to create predictable CPU-intensive workloads for benchmarking purposes. Perfect for testing system performance, comparing hardware, or demonstrating algorithmic complexity.

## Features

### 📊 Mathematical & Computational
- **Fibonacci (Naive Recursive)** - Exponential time complexity without memoization
- **Matrix Multiplication** - O(n³) triple nested loop implementation
- **Prime Factorization** - Trial division up to √n
- **Permutation Generation** - Factorial growth complexity
- **GCD (Naive)** - Tests all numbers instead of Euclidean algorithm
- **Power Calculation (Naive)** - Repeated multiplication instead of fast exponentiation

### 🔄 Sorting & Searching
- **Bubble Sort** - O(n²) with simple swap logic
- **Selection Sort** - O(n²) minimum-finding approach
- **Insertion Sort** - O(n²) sorted insertion method
- **Linear Search** - O(n) sequential searching
- **Duplicate Finding** - Nested loop approach

### 🎨 Graphics & Simulation
- **Mandelbrot Set** - Complex number iteration with beautiful output
- **Monte Carlo Pi** - Random point generation for π estimation
- **Conway's Game of Life** - Cellular automaton simulation
- **Ray Tracing** - Basic ray-sphere intersection calculations

### 📝 String Processing
- **Levenshtein Distance** - Dynamic programming edit distance
- **Brute Force Pattern Matching** - O(n×m) string searching
- **Longest Common Subsequence** - DP approach for sequence matching
- **Character Frequency** - Naive counting with nested loops
- **Palindrome Checking** - Recursive character comparison
- **Substring Generation** - O(n³) all possible substrings

### 🔐 Cryptographic & Hashing
- **Simple Hash Functions** - Polynomial rolling hash
- **MD5-Style Hashing** - Simplified cryptographic operations
- **Caesar Cipher** - All 26 shifts with brute force cracking
- **Substitution Cipher** - Complex character mapping
- **XOR Cipher** - Repeating key encryption
- **Checksum Calculations** - Multiple checksum algorithms

## Installation

Add `baenk` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:baenk, "~> 0.1.0"},
    {:benchee, "~> 1.0"}
  ]
end
```

## Quick Start

### Run Pre-built Benchmark Suites

```elixir
# Complete benchmark suite
Baenk.run_benchmark_suite()

# Category-specific benchmarks
Baenk.benchmark_mathematical()
Baenk.benchmark_sorting()
Baenk.benchmark_graphics()
Baenk.benchmark_strings()
Baenk.benchmark_crypto()
```

### Create Custom Benchmarks

```elixir
# Simple custom benchmark
Benchee.run(%{
  "fibonacci(20)" => fn -> Baenk.Mathematical.fibonacci(20) end,
  "fibonacci(25)" => fn -> Baenk.Mathematical.fibonacci(25) end,
  "bubble_sort" => fn -> 
    list = Baenk.Sorting.generate_large_list(100)
    Baenk.Sorting.bubble_sort(list) 
  end
})
```

### Individual Function Usage

```elixir
# Mathematical functions
Baenk.Mathematical.fibonacci(30)
matrix = Baenk.Mathematical.generate_matrix(10)
Baenk.Mathematical.matrix_multiply(matrix, matrix)

# Sorting algorithms
list = [64, 34, 25, 12, 22, 11, 90]
Baenk.Sorting.bubble_sort(list)
Baenk.Sorting.linear_search(list, 25)

# Graphics simulations
Baenk.Graphics.monte_carlo_pi(10000)
grid = Baenk.Graphics.generate_random_grid(20, 20)
Baenk.Graphics.game_of_life_generations(grid, 10)

# String processing
Baenk.StringProcessing.levenshtein_distance("hello", "world")
Baenk.StringProcessing.brute_force_search("hello world", "wor")

# Cryptographic functions
Baenk.Crypto.caesar_cipher("HELLO", 3)
Baenk.Crypto.monte_carlo_pi(5000)
```

## Examples

Run the example script to see all functions in action:

```bash
elixir examples/benchmark_examples.exs
```

### Fibonacci Performance Comparison

```elixir
Benchee.run(%{
  "fibonacci(20)" => fn -> Baenk.Mathematical.fibonacci(20) end,
  "fibonacci(25)" => fn -> Baenk.Mathematical.fibonacci(25) end,
  "fibonacci(30)" => fn -> Baenk.Mathematical.fibonacci(30) end
}, time: 5)
```

### Sorting Algorithm Race

```elixir
test_data = Baenk.Sorting.generate_large_list(200)

Benchee.run(%{
  "bubble_sort" => fn -> Baenk.Sorting.bubble_sort(test_data) end,
  "selection_sort" => fn -> Baenk.Sorting.selection_sort(test_data) end,
  "insertion_sort" => fn -> Baenk.Sorting.insertion_sort(test_data) end
})
```

### Graphics Benchmark

```elixir
Benchee.run(%{
  "mandelbrot_20x20" => fn -> 
    Baenk.Graphics.mandelbrot_grid(20, 20, -2.0, 1.0, -1.5, 1.5) 
  end,
  "monte_carlo_10k" => fn -> Baenk.Graphics.monte_carlo_pi(10000) end,
  "game_of_life" => fn ->
    grid = Baenk.Graphics.generate_random_grid(15, 15)
    Baenk.Graphics.game_of_life_generations(grid, 10)
  end
})
```

## Module Organization

- **`Baenk.Mathematical`** - Mathematical and computational algorithms
- **`Baenk.Sorting`** - Sorting and searching algorithms  
- **`Baenk.Graphics`** - Graphics and simulation functions
- **`Baenk.StringProcessing`** - String manipulation and processing
- **`Baenk.Crypto`** - Cryptographic and hashing functions

## Use Cases

### 🔬 Performance Testing
- Compare CPU performance between different machines
- Test system load handling capabilities
- Measure performance impact of system changes

### 📚 Educational Purposes
- Demonstrate algorithmic complexity (Big O notation)
- Show the difference between efficient and inefficient algorithms
- Teaching tool for computer science concepts

### ⚡ System Benchmarking
- Stress testing CPU performance
- Memory usage analysis with Benchee's memory measurements
- Comparative performance analysis

### 🎯 Development & Optimization
- Baseline measurements for optimization work
- Performance regression testing
- Load testing applications

## Configuration

All functions are designed to be CPU-intensive by default, but you can adjust intensity:

```elixir
# Adjust problem size
Baenk.Mathematical.fibonacci(35)  # More intensive
Baenk.Graphics.monte_carlo_pi(100000)  # Higher precision

# Use larger datasets
big_matrix = Baenk.Mathematical.generate_matrix(50)
huge_list = Baenk.Sorting.generate_large_list(5000)
```

## Testing

Run the test suite to verify all functions work correctly:

```bash
mix test
```

## Why "Baenk"?

**B**enchmark **A**lgorithms **E**ffectively **N**ow - **K**ind of! 😄

The name also sounds like "bank" - where you store your performance benchmarks!

## Contributing

Contributions are welcome! Please ensure:

1. New functions are intentionally inefficient for CPU load
2. Functions are well-documented with complexity analysis
3. Include tests for correctness
4. Add examples to the benchmark suites

## License

MIT License - see LICENSE file for details.

## Acknowledgments

- Built for use with [Benchee](https://github.com/bencheeorg/benchee)
- Inspired by classical inefficient algorithms for educational purposes
- Thanks to the Elixir community for performance measurement tools

---

**⚠️ Warning**: These algorithms are intentionally inefficient! Do not use them in production code. They exist solely for benchmarking and educational purposes.